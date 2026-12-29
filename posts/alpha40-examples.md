# AutoHotkey v2.1-alpha.40: Six Scripts for Ternaries, Callbacks and Hotstring Options

Alpha.40 (December 6, 2026) is a fix release with two visible changes: an unknown hotstring option is now an error, and error dialogs show a function's name on its opening brace. The [earlier alpha.40 post](post.html?slug=alpha40-module-init-unset) covers the release notes. This one adds scripts that run.

The scripts are in [`examples/alpha40/`](https://github.com/TrueCrimeDev/AHKv2_LLMs/tree/main/examples/alpha40). Each one prints what the engine does.

**`Print` is a fork built-in**, not stock AutoHotkey. `Print("x = {}", x)` formats through `Format` and writes one line to stdout. On stock AutoHotkey add this line under `#Requires` and pipe through `| more`:

```ahk2
Print(fmt := "", args*) => FileAppend((args.Length ? Format(fmt, args*) : fmt) "`n", "*")
```

---

## 1. A ternary branch can return no value

In a standalone `a ? b() : c()`, either call may return nothing. Alpha.39 threw `UnsetError` "No value was returned." unless the call that ran was the last one in the expression.

`Toggle` picks between two methods that return nothing. An assignment still needs a value, so the last case throws.

```ahk2
#Requires AutoHotkey v2.1-alpha.40

class Door {
    IsOpen := false
    Open() {
        this.IsOpen := true
        Print("opening")
    }
    Close() {
        this.IsOpen := false
        Print("closing")
    }
    Toggle() {
        (this.IsOpen) ? this.Close() : this.Open()
    }
}

; Open and Close return nothing. The first Toggle takes the last branch, which
; worked before. The second takes the first branch, which is the fixed case.
front := Door()
front.Toggle()
front.Toggle()

; Nested ternaries follow the same rule.
Low() {
    Print("low")
}
High() {
    Print("high")
}
Normal() {
    Print("normal")
}
for n in [5, 50, 95]
    (n < 10) ? Low() : (n > 90) ? High() : Normal()

; An assignment still needs a value, so this one throws after Low has run.
try
    result := front.IsOpen ? 1 : Low()
catch UnsetError as e
    Print("assignment: {}", e.Message)
```

Output:

```text
opening
closing
low
normal
high
low
assignment: No value was returned.
```

Source: [`01_ternary_unset.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha40/01_ternary_unset.ahk)

---

## 2. A reference to an imported function runs its module

Alpha.39 resolved `handler := Greet` at load time without running the module, so the function could read variables that had no value yet. Here a dispatch table stores two imported functions, and `Prefix` has its value when they are called.

```ahk2
#Requires AutoHotkey v2.1-alpha.40

#Module Commands
Print("[Commands runs]")
global Prefix := "cmd"
Greet(name) => Prefix ": hello " name
Shout(name) => Prefix ": " StrUpper(name) "!"

#Module App
#Import Commands {Greet, Shout}

; A dispatch table holds references and calls nothing while it is being built.
table := Map("greet", Greet, "shout", Shout)
Print("table built with {} commands", table.Count)

for name in ["greet", "shout"]
    Print(table[name]("ada"))
```

Output:

```text
[Commands runs]
table built with 2 commands
cmd: hello ada
cmd: ADA!
```

Source: [`02_imported_function_refs.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha40/02_imported_function_refs.ahk)

---

## 3. Float parameters in `CallbackCreate`

On x64, native code passes the first four floating-point arguments in `xmm0` to `xmm3`. Alpha.39 read them from the integer registers. `DllCall` fills both sets, which hid the bug.

The script writes an 18-byte thunk that loads only `xmm0` and `xmm1`, clears the integer registers and jumps to the callback. On alpha.39 a callback called this way received 0.0 for both numbers.

```ahk2
#Requires AutoHotkey v2.1-alpha.40

if A_PtrSize != 8 {
    Print("This example needs the 64-bit engine.")
    ExitApp()
}

; mov rax,rcx / movsd xmm0,[rdx] / movsd xmm1,[rdx+8] / xor ecx,ecx
; xor edx,edx / jmp rax
code := [0x48, 0x89, 0xC8, 0xF2, 0x0F, 0x10, 0x02, 0xF2, 0x0F, 0x10, 0x4A, 0x08
    , 0x31, 0xC9, 0x31, 0xD2, 0xFF, 0xE0]
thunk := DllCall("VirtualAlloc", "Ptr", 0, "UPtr", code.Length, "UInt", 0x3000, "UInt", 0x40, "Ptr")
for i, b in code
    NumPut("UChar", b, thunk, i - 1)

; Calls fn(x, y) the way compiled code does: the values are only in xmm0/xmm1.
NativeCall(fn, x, y) {
    args := Buffer(16)
    NumPut("Double", x, "Double", y, args)
    cb := CallbackCreate(fn, , [Float64, Float64, Float64])
    try
        return DllCall(thunk, "Ptr", cb, "Ptr", args, "Double")
    finally
        CallbackFree(cb)
}

Print("add:        {}", NativeCall((a, b) => a + b, 1.5, 2.25))
Print("hypotenuse: {}", NativeCall((a, b) => Sqrt(a * a + b * b), 3.0, 4.0))
Print("power:      {}", NativeCall((a, b) => a ** b, 2.0, 0.5))

DllCall("VirtualFree", "Ptr", thunk, "UPtr", 0, "UInt", 0x8000)
```

Output:

```text
add:        3.75
hypotenuse: 5.0
power:      1.4142135623730951
```

Source: [`03_float_callbacks.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha40/03_float_callbacks.ahk)

---

## 4. Unknown hotstring options are errors

Alpha.39 ignored an option it did not recognise. Now `Hotstring()` throws "Invalid option.", and a `:opts:abc::` line with a bad option stops the script from loading.

`CheckOptions` tests option strings by creating each hotstring switched off.

```ahk2
#Requires AutoHotkey v2.1-alpha.40

; Check option strings from a settings file before using them. Each hotstring
; is created switched off, so nothing on the desktop is affected.
CheckOptions(opts) {
    try {
        Hotstring(":" opts ":zqx" A_TickCount, "text", "Off")
        return "ok"
    } catch Error as e
        return e.Message
}

for opts in ["*", "*?", "C1", "SI", "K-1", "Q", "*W"]
    Print("{:-4} {}", opts, CheckOptions(opts))

; The options-only form is checked too. NoMouse belongs to #Hotstring only.
for opts in ["*0 C1", "NoMouse"] {
    try {
        Hotstring(opts)
        Print("Hotstring('{}') ok", opts)
    } catch Error as e
        Print("Hotstring('{}') {}", opts, e.Message)
}
ExitApp()
```

Output:

```text
*    ok
*?   ok
C1   ok
SI   ok
K-1  ok
Q    Invalid option.
*W   Invalid option.
Hotstring('*0 C1') ok
Hotstring('NoMouse') Invalid option.
```

Source: [`04_hotstring_option_errors.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha40/04_hotstring_option_errors.ahk)

---

## 5. RegEx on U+FC00 to U+FFFF

A check added in v2.0.32 for invalid UTF-16 also rejected these valid characters at the start or end of a pattern or haystack. The range includes the byte order mark U+FEFF and the replacement character U+FFFD. Alpha.39 raised "PCRE execution error."

```ahk2
#Requires AutoHotkey v2.1-alpha.40

bom := Chr(0xFEFF), bad := Chr(0xFFFD)

; A byte order mark at the start of text that was read or pasted.
text := bom "name=ada"
clean := RegExReplace(text, "^" bom)
Print("strip BOM: {} -> {} characters, starts with '{}'", StrLen(text), StrLen(clean), SubStr(clean, 1, 4))

; A replacement character at the end shows that decoding cut a character short.
for sample in ["complete", "cut off" bad]
    Print("'{}' damaged: {}", RTrim(sample, bad), RegExMatch(sample, bad "$") ? "yes" : "no")

; Fullwidth punctuation is in the range too.
Print("fullwidth: {}", RegExReplace(Chr(0xFF01) "stop" Chr(0xFF01), "[" Chr(0xFF01) "]", "!"))
```

Output:

```text
strip BOM: 9 -> 8 characters, starts with 'name'
'complete' damaged: no
'cut off' damaged: yes
fullwidth: !stop!
```

Source: [`05_regex_bom.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha40/05_regex_bom.ahk)

---

## 6. Function names on opening braces

Where an error dialog or `ListLines` shows the brace that opens a function, it now shows `Name(…) {`. Alpha.39 showed `{`. The brace of an `if` is still `{`.

The fork's `_ScriptGetLines` returns the same text. The script replaces the ellipsis character with three dots for the console.

```ahk2
#Requires AutoHotkey v2.1-alpha.40

Load(path, retries := 3) {
    return path
}
Save(path) {
    if (path = "") {
        return false
    }
    return true
}

; Print the lines around one statement in each function. The first line names
; the function, and the brace of the if inside Save is still shown as "{".
for number in [8, 12] {
    Print("around line {}:", number)
    for line in _ScriptGetLines(A_LineFile, number, 3)
        Print("  {:2}  {}", line.Number, StrReplace(line.Text, Chr(0x2026), "..."))
}
```

Output:

```text
around line 8:
   7  Load(...) {
   8  Return path
   9  }
around line 12:
  10  Save(...) {
  11  If (path = "")
  11  {
  12  Return 0
  13  }
  14  Return 1
  15  }
```

Source: [`06_function_brace_names.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha40/06_function_brace_names.ahk)

---

## Also in this release

- `#SuspendExempt` in an imported file no longer affects later `Hotkey()` calls.
- A rethrown error shows its original line in the error dialog.
- The hotstring `S` option no longer swallows the character after it, as in `:S*:a::b`.
- Breakpoints on parameter default initializers work again.

## Running them

Every script has `#Requires AutoHotkey v2.1-alpha.40`, so an older version stops before running it.

```powershell
AutoHotkey64.exe examples\alpha40\01_ternary_unset.ahk | more
```

Script 6 needs the fork because of `_ScriptGetLines`. The other five use no fork built-in besides `Print`. In upstream's alpha.40, `Hotstring("NoMouse")` reports its error on a later line, so the last line of script 4 can differ on stock AutoHotkey. The fork fixed that. They were run on the fork only.

*Output is from `2.1-alpha.40+Console`. The earlier behaviour is taken from the fork's [release notes](https://github.com/TrueCrimeDev/AutoHotkey/blob/alpha/docs/alpha/v2.1-alpha.40.md) and regression tests, not from a new run.*
