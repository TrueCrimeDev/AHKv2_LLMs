# AutoHotkey v2.1-alpha.41: Four Scripts for Module Startup Order

Alpha.41 (December 20, 2026) changes when modules run. `__Main` runs first unless it imports something, an imported module runs before the module that imports it, and each module gets its own thread settings. `#Import` has two new options, `*Lazy` and `*NoRun`.

The scripts are in [`examples/alpha41/`](https://github.com/TrueCrimeDev/AHKv2_LLMs/tree/main/examples/alpha41). Each one prints what the engine does.

**`Print` is a fork built-in**, not stock AutoHotkey. `Print("x = {}", x)` formats through `Format` and writes one line to stdout. On stock AutoHotkey add this line under `#Requires` and pipe through `| more`:

```ahk2
Print(fmt := "", args*) => FileAppend((args.Length ? Format(fmt, args*) : fmt) "`n", "*")
```

---

## 1. Module startup order

With no `#Import` in the main script, `__Main` runs first. Modules that nothing imports run after it in order of definition, and `Database` runs before `Server`, which imports it.

With the version line lowered, alpha.40 printed 3, 4, 2, 1. A script that relied on a sub-module running before the main code must now import it.

```ahk2
#Requires AutoHotkey v2.1-alpha.41

Print("1. __Main")

; Nothing imports Audit, so it runs after __Main, in order of definition.
#Module Audit
Print("2. Audit")

; Server imports Database, which is defined later. Database still runs first,
; so Server can use its variables straight away.
#Module Server
#Import Database {Connection}
Print("4. Server uses " Connection)

#Module Database
global Connection := "db://local"
Print("3. Database")
```

Output:

```text
1. __Main
2. Audit
3. Database
4. Server uses db://local
```

Source: [`01_startup_order.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha41/01_startup_order.ahk)

---

## 2. `*Lazy` and `*NoRun`

`*Lazy` leaves a module until the first use of an imported name. `*NoRun` never runs the module because of the import, so an imported variable has no value until the module takes its own turn after `__Main`. Alpha.40 rejects both with "Invalid import".

```ahk2
#Requires AutoHotkey v2.1-alpha.41

#Module Dictionary
Print("  [Dictionary loads]")
global Words := Map("hello", "bonjour", "cat", "chat")
Translate(word) => Words.Get(word, word)

#Module Plugin
Print("  [Plugin runs in its own turn]")
global Ready := true

#Module __Main
#Import Dictionary *Lazy {Translate}
#Import Plugin *NoRun {Ready}

Print("main starts")

; Dictionary has not run yet. The first use of Translate runs it.
Print("cat -> {}", Translate("cat"))
Print("hello -> {}", Translate("hello"))

; Reading Ready does not run Plugin, so the variable has no value here.
Print("Plugin ready: {}", IsSet(Ready) ? "yes" : "not yet")
Print("main ends")
```

Output:

```text
main starts
  [Dictionary loads]
cat -> chat
hello -> bonjour
Plugin ready: not yet
main ends
  [Plugin runs in its own turn]
```

Source: [`02_lazy_and_norun.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha41/02_lazy_and_norun.ahk)

---

## 3. Settings stay in their module

`WindowLibrary` changes `DetectHiddenWindows` and `SetTitleMatchMode` for itself. The main script and its timer keep the defaults.

On alpha.40 all three lines printed `hidden=1 match=3`.

```ahk2
#Requires AutoHotkey v2.1-alpha.41

#Module WindowLibrary
DetectHiddenWindows(true)
SetTitleMatchMode(3)
Print("library: hidden={} match={}", A_DetectHiddenWindows, A_TitleMatchMode)

#Module __Main
#Import WindowLibrary

Print("main:    hidden={} match={}", A_DetectHiddenWindows, A_TitleMatchMode)

; New threads start from the defaults, and the library did not change those.
SetTimer(Check, -20)
Check() {
    Print("timer:   hidden={} match={}", A_DetectHiddenWindows, A_TitleMatchMode)
    ExitApp()
}
```

Output:

```text
library: hidden=1 match=3
main:    hidden=0 match=2
timer:   hidden=0 match=2
```

Source: [`03_module_thread_settings.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha41/03_module_thread_settings.ahk)

---

## 4. `FileGetSize`, `FileGetTime` and `Mod`

These fixes come from v2.0.35. On alpha.40, `FileGetSize` and `FileGetTime` returned the values of the first file matching a wildcard path, and `Mod(-0x8000000000000000, -1)` ended the script with "System exception 0xC0000095." and exit code 11.

```ahk2
#Requires AutoHotkey v2.1-alpha.41

pattern := A_ScriptDir "\*.ahk"
for fn in [FileGetSize, FileGetTime] {
    try
        Print("{}: {}", fn.Name, fn(pattern))
    catch ValueError as e
        Print("{}: {}", fn.Name, e.Message)
}

; FileExist still takes a pattern. Use a file loop to get one file's details.
Print("FileExist finds a match: {}", FileExist(pattern) ? "yes" : "no")
newest := "", stamp := ""
Loop Files pattern
    if StrCompare(A_LoopFileTimeModified, stamp) >= 0
        stamp := A_LoopFileTimeModified, newest := A_LoopFileName
Print("file loop found a newest file: {}", newest != "" ? "yes" : "no")

Print("Mod(min Int64, -1) = {}", Mod(-0x8000000000000000, -1))
```

Output:

```text
FileGetSize: Parameter #1 of FileGetSize is invalid.
FileGetTime: Parameter #1 of FileGetTime is invalid.
FileExist finds a match: yes
file loop found a newest file: yes
Mod(min Int64, -1) = 0
```

Source: [`04_file_and_mod_fixes.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha41/04_file_and_mod_fixes.ahk)

---

## Also in this release

- `#HotIf`, `#UseHook`, `#InputLevel` and the other positional hotkey directives, and `#Hotstring` options, affect only the module they appear in. No script covers this.
- `#StructPack` is kept when a module is closed and reopened.
- `FileExist` and `FileGetAttrib` work on a locked file.

## Running them

Every script has `#Requires AutoHotkey v2.1-alpha.41`, so an older version stops before running it.

```powershell
AutoHotkey64.exe examples\alpha41\01_startup_order.ahk | more
```

The scripts use no fork built-in besides `Print`. They were run on the fork only.

*Output is from `2.1-alpha.41+Console`. The alpha.40 behaviour is from running the same scripts on `2.1-alpha.40+Console` with the version line lowered. The other changes are from the fork's [release notes](https://github.com/TrueCrimeDev/AutoHotkey/blob/alpha/docs/alpha/v2.1-alpha.41.md).*
