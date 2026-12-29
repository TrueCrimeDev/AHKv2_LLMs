;@claim: A DllCall with the "Void" return type yields no value.
;@category: builtin
;@source: posts/alpha30-void-and-removals.md
;@mutate: ?? "none") = "none" => ?? "none") = "some"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
st := Buffer(16, 0)
Chk((DllCall("kernel32\GetLocalTime", "Ptr", st, "Void") ?? "none") = "none")
Chk(NumGet(st, "UShort") > 2000)
Print("PASS 019")
