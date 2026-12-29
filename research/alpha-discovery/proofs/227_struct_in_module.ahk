;@claim: A struct defined inside a module is constructed through the module object and keeps its own type name.
;@category: module
;@source: novel
;@novel-check: grep for a struct definition after a #Module line in posts/alpha*, wiki, examples, advent found none
;@mutate: v.y = 2 => v.y = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module Geo
struct V2 {
    x : Int32
    y : Int32
}
Mk(a, b) => V2(a, b)
#Module __Main
#Import Geo
v := Geo.V2(1, 2)
Chk(v.y = 2 && Type(Geo.Mk(3, 4)) = "V2" && Geo.Mk(1, 1) is Geo.V2)
Print("PASS 227")
