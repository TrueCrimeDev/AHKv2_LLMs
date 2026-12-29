;@claim: ahk_opt Hidden forwards through ahk_group lookups and combines with ahk_opt RegEx without altering global DetectHiddenWindows or TitleMatchMode.
;@category: builtin
;@source: fork docs/alpha/v2.1-alpha.25.md
;@mutate: h1 = A_ScriptHwnd => h1 = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
GroupAdd("SelfGrp390", "ahk_id " A_ScriptHwnd)
h0 := WinExist("ahk_group SelfGrp390")
h1 := WinExist("ahk_group SelfGrp390 ahk_opt Hidden")
h2 := WinExist(".* ahk_id " A_ScriptHwnd " ahk_opt Hidden RegEx")
Chk(h0 = 0 && h1 = A_ScriptHwnd && h2 = A_ScriptHwnd && A_DetectHiddenWindows = 0 && A_TitleMatchMode = 2)
Print("PASS 390")
