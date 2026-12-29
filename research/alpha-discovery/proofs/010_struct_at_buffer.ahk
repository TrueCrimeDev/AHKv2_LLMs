;@claim: StructClass.At accepts a Buffer object in place of an address.
;@category: struct
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: v.x = 77 => v.x = 78
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
buf := Buffer(8, 0)
NumPut("Int", 77, buf)
v := PT.At(buf)
Chk(v.Ptr = buf.Ptr && v.x = 77)
Print("PASS 010")
