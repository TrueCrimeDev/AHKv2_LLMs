;@claim: ObjGetDataSize returns 0 for plain objects and Buffers without throwing, and returns the padded layout size for struct instances, typed class prototypes and typed array prototypes.
;@category: builtin
;@source: novel
;@novel-check: grep "ObjGetDataSize\(\{\}|ObjGetDataSize\(Buffer" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: ObjGetDataSize(Int32[4].Prototype) = 16 => ObjGetDataSize(Int32[4].Prototype) = 4
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct S3 {
    a : Int32
}
class C3 {
    a : Int32
}
Chk(ObjGetDataSize(S3()) = 4 && ObjGetDataSize(C3.Prototype) = 4 && ObjGetDataSize(Int32[4].Prototype) = 16 && ObjGetDataSize({}) = 0 && ObjGetDataSize(Buffer(12)) = 0)
Print("PASS 346")
