;@claim: Before a struct closes, GetOwnPropDesc omits calculated Offset and preserves a field-name Offset and Pack; after ObjGetDataSize closes it, Offset becomes the integer byte offset.
;@category: struct
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: dClosedC.Offset = 4 => dClosedC.Offset = 2
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
GetDesc(obj, name) => Object.Prototype.GetOwnPropDesc.Call(obj, name)
struct Lazy {
    a : UInt8
    b : Int32
}
DefineProp(Lazy.Prototype, "c", {Type: Int16, Offset: "b", Pack: 1})
dOpenB := GetDesc(Lazy.Prototype, "b")
dOpenC := GetDesc(Lazy.Prototype, "c")
sz := ObjGetDataSize(Lazy.Prototype)
dClosedB := GetDesc(Lazy.Prototype, "b")
dClosedC := GetDesc(Lazy.Prototype, "c")
Chk(!IsSet(dOpenB.Offset) && dOpenC.Offset = "b" && dOpenC.Pack = 1 && sz = 8 && dClosedB.Offset = 4 && dClosedC.Offset = 4)
Print("PASS 334")
