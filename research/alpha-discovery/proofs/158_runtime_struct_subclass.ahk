;@claim: Class(name, StructClass) derives a struct at run time that inherits the fields, accepts more typed fields and widens the constructor.
;@category: struct
;@source: novel
;@novel-check: grep 'Class\("' in posts/alpha*, wiki, examples, advent found no run-time class creation call
;@mutate: v.z = 3 => v.z = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
P2 := Class("P2", PT)
DefineProp(P2.Prototype, "z", {Type: Int32})
v := P2(1, 2, 3)
Chk(v.Size = 12 && v.z = 3 && Type(v) = "P2" && v is PT)
Print("PASS 158")
