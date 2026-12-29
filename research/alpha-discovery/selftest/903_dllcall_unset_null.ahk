;@claim: DllCall accepts unset for a Str argument and passes a null pointer.
;@category: builtin
;@source: examples/alpha37/03_dllcall_unset_null.ahk
;@mutate: h != 0 => h = 0
;@expect: accept
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
h := DllCall("GetModuleHandleW", "Str", unset, "Ptr")
Chk(h != 0)
Print("PASS 903")
