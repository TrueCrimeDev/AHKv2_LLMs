# AutoHotkey v2.1-alpha.39: Four Scripts for Function Definitions and Fixes

Alpha.39 (November 14, 2026) is a fix release. Each function body is now kept in its own list of lines, which allows a function definition expression as the body of an `if` or `else` and keeps error dialogs and `ListLines` to the current function. It also fixes `WinGetTransparent` and references to module variables.

The scripts are in [`examples/alpha39/`](https://github.com/TrueCrimeDev/AHKv2_LLMs/tree/main/examples/alpha39). Each one prints what the engine does.

**`Print` is a fork built-in**, not stock AutoHotkey. `Print("x = {}", x)` formats through `Format` and writes one line to stdout. On stock AutoHotkey add this line under `#Requires` and pipe through `| more`:

```ahk2
Print(fmt := "", args*) => FileAppend((args.Length ? Format(fmt, args*) : fmt) "`n", "*")
```

---

## 1. Function definitions under `if` and `else`

`fmt := Name(n) { ... }` can be the only statement under an `if` or `else`. Alpha.38 stopped at load time with "Unexpected function".

`MakeFormatter` picks one of three implementations and returns it. `MakeStepper` does the same with closures that keep a counter.

```ahk2
#Requires AutoHotkey v2.1-alpha.39

; Choose an implementation once, then call it without testing again.
MakeFormatter(style) {
    if style = "bytes"
        fmt := Bytes(n) {
            units := ["B", "KB", "MB", "GB"]
            i := 1
            while n >= 1024 && i < units.Length
                n /= 1024, i++
            return Round(n, 1) " " units[i]
        }
    else if style = "clock"
        fmt := Clock(n) {
            return Format("{:02}:{:02}:{:02}", n // 3600, Mod(n // 60, 60), Mod(n, 60))
        }
    else
        fmt := Plain(n) => String(n)
    return fmt
}

for style in ["bytes", "clock", "plain"] {
    fmt := MakeFormatter(style)
    Print("{}: {} -> {}", style, fmt.Name, fmt(98765))
}

; The definition is still a closure, so each branch can capture local state.
MakeStepper(step, wrapAt := 0) {
    n := 0
    if wrapAt
        next := Wrapping() {
            n := Mod(n + step, wrapAt)
            return n
        }
    else
        next := Growing() => n += step
    return next
}
wrapping := MakeStepper(4, 10), growing := MakeStepper(4)
Loop 4
    Print("step {}: wrapping {}, growing {}", A_Index, wrapping(), growing())
```

Output:

```text
bytes: Bytes -> 96.5 KB
clock: Clock -> 27:26:05
plain: Plain -> 98765
step 1: wrapping 4, growing 4
step 2: wrapping 8, growing 8
step 3: wrapping 2, growing 12
step 4: wrapping 6, growing 16
```

Source: [`01_function_expressions_in_if.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha39/01_function_expressions_in_if.ahk)

---

## 2. Function bodies are separate line lists

A function body is unlinked from the code around it while the script loads. `ListLines` no longer records a body that execution skipped, and error dialogs show only lines from the current function.

The fork's `_ScriptGetLines(file, line, range)` walks the same links, so the script uses it to print them. Around a line inside `Area`, the range stops at the braces. Around a line outside, it steps over the body. In alpha.38 a range could run across the braces in either direction. The line numbers count the file's header comment, which is left out below.

```ahk2
#Requires AutoHotkey v2.1-alpha.39

before := 1
Area(w, h) {
    size := w * h
    return size
}
after := 2

Show(label, lines) {
    Print(label)
    for line in lines
        Print("  {:2}  {}", line.Number, line.Text)
}

; Three lines either side of a line inside Area. The range stops at its braces.
Show("around line 10:", _ScriptGetLines(A_LineFile, 10, 3))

; One line either side of the line after Area. The range steps over the body.
Show("around line 13:", _ScriptGetLines(A_LineFile, 13, 1))
```

Output:

```text
around line 10:
   9  Area(…) {
  10  size := w * h
  11  Return size
  12  }
around line 13:
   8  before := 1
  13  after := 2
  22  Show("around line 10:", _ScriptGetLines(A_LineFile, 10, 3))
```

Source: [`02_function_line_lists.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha39/02_function_line_lists.ahk)

---

## 3. `WinGetTransparent` returns `""`

A window with no transparency level gives an empty string. Under a v2.1 `#Requires`, alpha.38 returned no value, so `level := WinGetTransparent(hwnd)` threw `UnsetError`.

`Dimmed` saves the level, changes it, runs a function and restores what was there, including the "not set" case.

```ahk2
#Requires, alpha.38 returned no value at all, so assigning the
; result threw UnsetError. The windows below are created hidden and never shown.
#Requires AutoHotkey v2.1-alpha.39
DetectHiddenWindows(true)

Describe(hwnd) {
    level := WinGetTransparent(hwnd)
    return level = "" ? "not set" : Format("{} of 255 ({}%)", level, Round(level / 255 * 100))
}

win := Gui(, "Transparency test")
Print("new window:   {}", Describe(win.Hwnd))
WinSetTransparent(128, win.Hwnd)
Print("set to 128:   {}", Describe(win.Hwnd))
WinSetTransparent("Off", win.Hwnd)
Print("turned off:   {}", Describe(win.Hwnd))

; Save and restore works for both kinds of window. "" means "put it back to Off".
Dimmed(hwnd, level, action) {
    saved := WinGetTransparent(hwnd)
    WinSetTransparent(level, hwnd)
    try
        action()
    finally
        WinSetTransparent(saved = "" ? "Off" : saved, hwnd)
}
Dimmed(win.Hwnd, 60, () => Print("while dimmed: {}", Describe(win.Hwnd)))
Print("restored:     {}", Describe(win.Hwnd))
win.Destroy()
```

Output:

```text
new window:   not set
set to 128:   128 of 255 (50%)
turned off:   not set
while dimmed: 60 of 255 (24%)
restored:     not set
```

Source: [`03_wingettransparent.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha39/03_wingettransparent.ahk)

---

## 4. References to module variables

`&Settings.Volume` is now a counted reference. Before the fix (upstream #381) it was not counted, and the process could crash on exit. The fork had this fix before alpha.39.

The script passes two module variables ByRef to `Clamp`, then stores a reference and assigns through it.

```ahk2
#Requires AutoHotkey v2.1-alpha.39

#Module Settings
global Volume := 140
global Speed := -3
Report() => Format("Volume={} Speed={}", Volume, Speed)

#Module __Main
#Import Settings

Clamp(&value, low, high) {
    value := Min(Max(value, low), high)
}

Print("before: {}", Settings.Report())
Clamp(&Settings.Volume, 0, 100)
Clamp(&Settings.Speed, 1, 10)
Print("after:  {}", Settings.Report())

; The reference can be stored and used after the statement that made it.
ref := &Settings.Volume
%ref% := 55
Print("stored: {}", Settings.Report())
```

Output:

```text
before: Volume=140 Speed=-3
after:  Volume=100 Speed=1
stored: Volume=55 Speed=1
```

Source: [`04_module_variable_refs.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha39/04_module_variable_refs.ahk)

---

## Also in this release

- Struct regressions from alpha.38 (upstream #371 to #374 and #376 to #380) and the wildcard re-export lookup (#375).
- The default `Gui` font size when the current DPI differs from the logon DPI.
- `#Import` resolution in nested functions that have no `#Import` of their own.
- Debugger, RegEx and `Format` fixes from the v2.0 merge.

## Running them

Every script has `#Requires AutoHotkey v2.1-alpha.39`, so an older version stops before running it.

```powershell
AutoHotkey64.exe examples\alpha39\01_function_expressions_in_if.ahk | more
```

Script 2 needs the fork because of `_ScriptGetLines`. The other three use no fork built-in besides `Print`. They were run on the fork only.

*Output is from `2.1-alpha.40+Console`. The earlier behaviour is taken from the fork's [release notes](https://github.com/TrueCrimeDev/AutoHotkey/blob/alpha/docs/alpha/v2.1-alpha.39.md) and regression tests, not from a new run.*
