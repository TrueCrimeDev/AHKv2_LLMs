;@claim: Calling Clone on an ordinary class instance that has typed properties throws TypeError instead of copying or throwing MethodError.
;@category: error
;@source: fork docs/alpha/v2.1-alpha.34.md
;@mutate: err = "TypeError" => err = "MethodError"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class HasTyped {
    n : Int32
    tag := "ok"
}
h := HasTyped()
h.n := 5
err := ""
try h.Clone()
catch Error as e
    err := Type(e)
Chk(err = "TypeError")
Print("PASS 339")
