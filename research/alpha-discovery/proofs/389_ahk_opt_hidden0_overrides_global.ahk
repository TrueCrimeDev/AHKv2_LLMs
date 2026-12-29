;@claim: ahk_opt Hidden0 suppresses hidden-window detection for a single WinExist call even when DetectHiddenWindows(true) is active, without changing A_DetectHiddenWindows.
;@category: builtin
;@source: fork docs/alpha/v2.1-alpha.25.md
;@mutate: hOff = 0 => hOff = A_ScriptHwnd
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
DetectHiddenWindows(true)
hDef := WinExist("ahk_id " A_ScriptHwnd)
hOff := WinExist("ahk_id " A_ScriptHwnd " ahk_opt Hidden0")
Chk(hDef = A_ScriptHwnd && hOff = 0 && A_DetectHiddenWindows = 1)
Print("PASS 389")
