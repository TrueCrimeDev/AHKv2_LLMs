;@claim: #StructPack inside a struct body scopes packing to that struct without leaking to later structs, and bare #StructPack resets packing to natural alignment mid-struct.
;@category: struct
;@source: novel
;@novel-check: grep "^\s+#StructPack" and "#StructPack\s*$" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: cOff = 8 => cOff = 5
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
GetDesc(obj, name) => Object.Prototype.GetOwnPropDesc.Call(obj, name)
struct Packed1 {
    #StructPack 1
    a : UInt8
    b : Int32
}
struct Unpacked {
    a : UInt8
    b : Int32
}
struct Mixed {
    a : UInt8
    #StructPack 1
    b : Int32
    #StructPack
    c : Int64
}
sz1 := ObjGetDataSize(Packed1.Prototype)
sz2 := ObjGetDataSize(Unpacked.Prototype)
sz3 := ObjGetDataSize(Mixed.Prototype)
bOff := GetDesc(Mixed.Prototype, "b").Offset
cOff := GetDesc(Mixed.Prototype, "c").Offset
Chk(sz1 = 5 && sz2 = 8 && sz3 = 16 && bOff = 1 && cOff = 8)
Print("PASS 336")
