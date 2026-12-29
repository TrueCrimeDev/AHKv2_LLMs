;@claim: A numeric class instance holds a value in __Value and DllCall accepts it by value with the class as its type.
;@category: builtin
;@source: posts/alpha37-examples.md
;@mutate: "Int") = 42 => "Int") = 43
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
n := Int32()
n.__Value := -42
Chk(DllCall("msvcrt\abs", Int32, n, "Int") = 42)
Print("PASS 017")
