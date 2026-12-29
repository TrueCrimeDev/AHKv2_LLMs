;@claim: DefineProp accepts another field's name as Offset and overlays the new typed field at that field's position.
;@category: struct
;@source: wiki/ahk2-wiki.md
;@mutate: r.full = 0xABCD1234 => r.full = 0x1234ABCD
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Reg {
    lo : UInt16
    hi : UInt16
}
DefineProp(Reg.Prototype, "full", {Type: UInt32, Offset: "lo"})
r := Reg()
r.lo := 0x1234, r.hi := 0xABCD
Chk(r.full = 0xABCD1234 && r.Size = 4)
Print("PASS 248")
