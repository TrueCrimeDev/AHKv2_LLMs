;@claim: StructClass.At returns a view over existing memory, and writes through the view reach that memory.
;@category: struct
;@source: posts/alpha28-unset-mode.md
;@mutate: NumGet(buf, 4, "Int") = 500 => NumGet(buf, 4, "Int") = 501
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
buf := Buffer(8, 0)
NumPut("Int", 11, buf)
v := PT.At(buf.Ptr)
v.y := 500
Chk(v.x = 11 && NumGet(buf, 4, "Int") = 500)
Print("PASS 009")
