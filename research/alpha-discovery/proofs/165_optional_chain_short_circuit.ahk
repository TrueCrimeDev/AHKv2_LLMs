;@claim: The ?. operator on an unset variable short-circuits the whole member chain that follows it.
;@category: syntax
;@source: examples/alpha30/02_maybe_call_index.ahk
;@mutate: ?? "deep") = "deep" => ?? "deep") = 5
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {a: {b: 5}}
Chk(((z?.a.b) ?? "deep") = "deep" && ((o?.a.b) ?? 0) = 5)
Print("PASS 165")
