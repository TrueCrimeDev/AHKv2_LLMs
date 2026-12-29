;@claim: Type returns "unset" for an omitted optional parameter passed with the maybe operator.
;@category: builtin
;@source: posts/alpha22-structs.md
;@mutate: F() = "unset" => F() = "Integer"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
F(a?) => Type(a?)
Chk(F() = "unset" && F(1) = "Integer")
Print("PASS 085")
