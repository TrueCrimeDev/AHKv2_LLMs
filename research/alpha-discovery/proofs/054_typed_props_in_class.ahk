;@claim: An ordinary class can declare typed properties, which gives instances a data block while they still accept own properties.
;@category: struct
;@source: posts/alpha36-data-views.md
;@mutate: ObjGetDataSize(o) = 2 => ObjGetDataSize(o) = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class Px {
    r : UInt8
    g : UInt8
}
o := Px()
o.r := 200, o.note := "own"
Chk(ObjGetDataSize(o) = 2 && o.r = 200 && o.note = "own" && (o is Struct) = 0)
Print("PASS 054")
