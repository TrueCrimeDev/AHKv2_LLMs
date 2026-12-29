;@claim: Indexing a method property such as obj.M[1] throws PropertyError because Func has no __Item, whereas v2.0 threw TypeError.
;@category: changed-behavior
;@source: fork docs/alpha/v2.1-alpha.37.md
;@mutate: err = "PropertyError" => err = "TypeError"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class Cls {
    M() => 1
}
obj := Cls()
err := ""
try v := obj.M[1]
catch Error as e
    err := Type(e)
Chk(err = "PropertyError")
Print("PASS 367")
