;@claim: DllCall accepts unset for a pointer-to-number argument such as UInt* and passes null for an output the caller does not want.
;@category: builtin
;@source: posts/alpha37-examples.md
;@mutate: tid != 0 => tid = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
tid := DllCall("GetWindowThreadProcessId", "Ptr", A_ScriptHwnd, "UInt*", unset, "UInt")
Chk(tid != 0)
Print("PASS 178")
