;@claim: A struct with nested struct fields cannot be built from struct arguments or from flattened values.
;@category: error
;@source: novel
;@novel-check: grep for constructors of structs with nested struct fields in posts/alpha*, wiki, examples, advent found only field-by-field assignment
;@mutate: n = 2 => n = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
struct RC {
    tl : PT
    br : PT
}
n := 0
try q := RC(PT(1, 2), PT(3, 4))
catch Error
    n += 1
try q := RC(1, 2, 3, 4)
catch Error
    n += 1
Chk(n = 2)
Print("PASS 132")
