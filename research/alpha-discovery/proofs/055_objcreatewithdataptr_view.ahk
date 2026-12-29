;@claim: ObjCreateWithDataPtr makes an instance of a typed class whose fields read existing memory.
;@category: builtin
;@source: posts/alpha36-data-views.md
;@mutate: v.Hex = "FF20" => v.Hex = "20FF"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class Px {
    r : UInt8
    g : UInt8
    Hex => Format("{:02X}{:02X}", this.r, this.g)
}
buf := Buffer(2, 0)
NumPut("UShort", 0x20FF, buf)
v := ObjCreateWithDataPtr(Px, buf.Ptr)
Chk(v.Hex = "FF20" && Type(v) = "Px")
Print("PASS 055")
