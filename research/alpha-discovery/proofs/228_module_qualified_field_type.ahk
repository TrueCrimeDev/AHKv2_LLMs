;@claim: A struct field can name its type through a module object or an imported alias of a struct from another module.
;@category: module
;@source: novel
;@novel-check: grep for a field typed "Module.Struct" in posts/alpha*, wiki, examples, advent found none
;@mutate: NumGet(s.Ptr, 12, "Int") = 7 => NumGet(s.Ptr, 12, "Int") = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module Geo
struct V2 {
    x : Int32
    y : Int32
}
#Module __Main
#Import Geo
#Import Geo {V2 as GV}
struct Seg {
    a : Geo.V2
    b : GV
}
s := Seg()
s.b.y := 7
Chk(s.Size = 16 && NumGet(s.Ptr, 12, "Int") = 7 && GV[2]().Size = 16)
Print("PASS 228")
