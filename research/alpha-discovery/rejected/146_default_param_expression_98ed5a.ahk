;@claim: A parameter's default value can be an expression that uses an earlier parameter or calls a function.
;@category: syntax
;@source: novel
;@novel-check: grep ":= *[a-z]\w* *\*|:= StrLen\(" inside parameter lists in posts/alpha*, wiki, examples, advent found no match
;@mutate: G(4) = 8 => G(4) = 4
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
G(a, b := a * 2) => b
H(a, b := StrLen(a)) => b
Chk(G(4) = 8 && G(4, 1) = 1 && H("four") = 4)
Print("PASS 146")
