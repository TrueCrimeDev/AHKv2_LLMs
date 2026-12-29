;@claim: DefineProp accepts a per-field Pack option on a typed property so a single field overrides natural alignment without #StructPack.
;@category: struct
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: d.Offset = 1 => d.Offset = 8
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct S1 {
    a : UInt8
}
DefineProp(S1.Prototype, "b", {Type: Int64, Pack: 1})
sz := ObjGetDataSize(S1.Prototype)
d := Object.Prototype.GetOwnPropDesc.Call(S1.Prototype, "b")
Chk(sz = 9 && d.Offset = 1 && d.Pack = 1)
Print("PASS 337")
