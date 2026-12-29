;@claim: A UInt16 array field works as an inline fixed-size string that StrPut fills and StrGet reads from the array object.
;@category: struct
;@source: novel
;@novel-check: grep "StrPut\(.*\.Ptr" and "StrGet\(\w+\.\w+\)" in posts/alpha*, wiki, examples, advent found no struct field case
;@mutate: StrGet(r.name) = "hello" => StrGet(r.name) = ""
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Rec {
    id : Int32
    name : UInt16[8]
}
r := Rec()
StrPut("hello", r.name.Ptr, 8)
Chk(r.Size = 20 && StrGet(r.name) = "hello" && r.name[1] = 104)
Print("PASS 220")
