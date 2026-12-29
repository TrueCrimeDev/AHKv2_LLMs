;@claim: The ?? operator accepts a Map item on its left side and supplies the fallback for a missing key.
;@category: syntax
;@source: posts/alpha28-unset-mode.md
;@mutate: = "dflt" => = "other"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
m := Map("a", 1)
Chk((m["zz"] ?? "dflt") = "dflt" && (m["a"] ?? "dflt") = 1)
Print("PASS 029")
