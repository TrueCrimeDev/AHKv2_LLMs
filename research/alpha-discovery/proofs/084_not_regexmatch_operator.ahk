;@claim: The !~= operator is true when the left string does not match the regular expression on the right.
;@category: syntax
;@source: posts/alpha22-structs.md
;@mutate: ("abc" !~= "^\d+$") = 1 => ("abc" !~= "^\d+$") = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Chk(("abc" !~= "^\d+$") = 1 && ("123" !~= "^[0-9]+$") = 0)
Print("PASS 084")
