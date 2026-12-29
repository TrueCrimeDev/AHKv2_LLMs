;@claim: The ahk_opt criterion sets window search options for a single call, so "ahk_opt Hidden" finds a hidden window.
;@category: builtin
;@source: examples/Alpha25_Example.ahk
;@mutate: seen = 0 => seen = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
seen := WinExist("ahk_id " A_ScriptHwnd) ? 1 : 0
found := WinExist("ahk_opt Hidden ahk_id " A_ScriptHwnd)
Chk(seen = 0 && found = A_ScriptHwnd)
Print("PASS 175")
