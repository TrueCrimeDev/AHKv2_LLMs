;@claim: ObjCreateWithDataPtr accepts a Buffer object in place of an address.
;@category: builtin
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: v.n = 41 => v.n = 0
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
class Vw {
    n : Int32
}
buf := Buffer(4, 0)
NumPut("Int", 41, buf)
v := ObjCreateWithDataPtr(Vw, buf)
Chk(v.n = 41 && ObjGetDataPtr(v) = buf.Ptr)
Print("PASS 250")
