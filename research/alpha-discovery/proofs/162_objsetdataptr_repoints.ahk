;@claim: ObjSetDataPtr repoints a typed-class view at different memory, while calling it on a struct instance fails.
;@category: builtin
;@source: novel
;@novel-check: grep "ObjSetDataPtr" in posts, wiki, examples, advent found no match
;@mutate: o.v = 22 => o.v = 11
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class Vw {
    v : Int32
}
struct PT {
    x : Int32
}
b1 := Buffer(4, 0), b2 := Buffer(4, 0)
NumPut("Int", 11, b1), NumPut("Int", 22, b2)
o := ObjCreateWithDataPtr(Vw, b1.Ptr)
first := o.v
ObjSetDataPtr(o, b2.Ptr)
r := "ok"
try ObjSetDataPtr(PT(), b2.Ptr)
catch Error
    r := "failed"
Chk(first = 11 && o.v = 22 && r = "failed")
Print("PASS 162")
