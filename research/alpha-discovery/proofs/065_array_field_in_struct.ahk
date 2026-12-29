;@claim: A struct field can be a fixed-size typed array stored inline.
;@category: struct
;@source: examples/alpha30/03_typed_structs.ahk
;@mutate: r.tag.Ptr - r.Ptr = 2 => r.tag.Ptr - r.Ptr = 4
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Rec {
    id : UInt16
    tag : Int8[4]
    ratio : Float64
}
r := Rec()
r.tag[3] := 65
Chk(r.Size = 16 && r.tag.Length = 4 && r.tag.Ptr - r.Ptr = 2 && NumGet(r.Ptr, 4, "Char") = 65)
Print("PASS 065")
