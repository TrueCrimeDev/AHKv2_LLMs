;@claim: A boxed Int32 passed with the Int32.Ptr parameter type receives a DllCall output value in __Value.
;@category: builtin
;@source: posts/alpha37-examples.md
;@mutate: n.__Value = DllCall("GetCurrentProcessId", "UInt") => n.__Value = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
n := Int32()
tid := DllCall("GetWindowThreadProcessId", "Ptr", A_ScriptHwnd, Int32.Ptr, n, "UInt")
Chk(tid != 0 && n.__Value = DllCall("GetCurrentProcessId", "UInt"))
Print("PASS 118")
