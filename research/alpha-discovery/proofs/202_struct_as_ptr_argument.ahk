;@claim: A struct instance can be passed directly where DllCall expects a Ptr and the callee fills its fields.
;@category: builtin
;@source: posts/alpha30-void-and-removals.md
;@mutate: now.mo <= 12 => now.mo > 12
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct STime {
    y : UInt16
    mo : UInt16
    rest : UInt16[6]
}
now := STime()
DllCall("kernel32\GetLocalTime", "Ptr", now, "Void")
Chk(now.y > 2000 && now.mo >= 1 && now.mo <= 12)
Print("PASS 202")
