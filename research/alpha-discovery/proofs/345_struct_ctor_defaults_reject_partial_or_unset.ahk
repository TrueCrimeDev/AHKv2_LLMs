;@claim: Even when struct fields declare default initializers, the struct constructor still requires all field arguments and throws TypeError if unset is passed for a field.
;@category: error
;@source: novel
;@novel-check: grep "Invalid number of parameters|Expected a Number but got an unset" with default struct initializers in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: e2 = "TypeError" => e2 = "UnsetError"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Defs {
    x : Int32 := 10
    y : Int32 := 20
}
d0 := Defs()
e1 := "", e2 := ""
try Defs(1)
catch Error as e
    e1 := e.Message
try Defs(1, unset)
catch Error as e
    e2 := Type(e)
Chk(d0.x = 10 && d0.y = 20 && e1 = "Invalid number of parameters." && e2 = "TypeError")
Print("PASS 345")
