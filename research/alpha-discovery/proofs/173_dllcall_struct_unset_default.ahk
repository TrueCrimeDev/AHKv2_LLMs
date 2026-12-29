;@claim: DllCall accepts unset for a struct-typed parameter and passes a default instance.
;@category: builtin
;@source: fork docs/alpha/v2.1-alpha.26.md
;@mutate: r = "void" => r = "threw"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct ST {
    f : UInt16[8]
}
r := "threw"
try r := DllCall("kernel32\GetSystemTime", ST, unset, "Void") ?? "void"
Chk(r = "void")
Print("PASS 173")
