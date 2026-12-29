;@claim: The ?? operator accepts a function call on its left side.
;@category: syntax
;@source: posts/alpha28-unset-mode.md
;@mutate: = "none5" => = "none6"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
F() {
}
G() => 5
Chk((F() ?? "none") (G() ?? "none") = "none5")
Print("PASS 027")
