;@claim: ObjCreateWithDataPtr can construct a Map subclass with an attached data pointer while skipping __New and preserving both map entries and own properties.
;@category: builtin
;@source: fork qa/tests/test_alpha36.ahk
;@mutate: m.Has("init") = 0 => m.Has("init") = 1
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
class TagMap extends Map {
    __New() {
        this["init"] := 1
    }
}
buf := Buffer(8, 0)
m := ObjCreateWithDataPtr(TagMap, buf)
m["a"] := 42
m.extra := "hi"
Chk(m.Has("init") = 0 && m["a"] = 42 && m.extra = "hi" && ObjGetDataPtr(m) = buf.Ptr)
Print("PASS 341")
