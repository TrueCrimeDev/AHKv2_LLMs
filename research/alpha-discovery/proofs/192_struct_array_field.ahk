;@claim: A struct field can be an inline array of another struct, and a view over a buffer writes through it.
;@category: struct
;@source: examples/alpha31/05_struct_and_property_fixes.ahk
;@mutate: NumGet(buf, 4, "Int") = 5 => NumGet(buf, 4, "Int") = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Inner {
    a : Int32
}
struct Outer {
    items : Inner[3]
    b : Int32
}
buf := Buffer(16, 0)
view := Outer.At(buf.Ptr)
view.items[2].a := 5
view.b := 9
Chk(Outer().Size = 16 && NumGet(buf, 4, "Int") = 5 && NumGet(buf, 12, "Int") = 9)
Print("PASS 192")
