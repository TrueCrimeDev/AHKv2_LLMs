;@claim: Indexing a struct class with a count creates a contiguous array of that struct.
;@category: struct
;@source: examples/alpha27/01_nested_struct_layout.ahk
;@mutate: ps[2].Ptr - ps[1].Ptr = 8 => ps[2].Ptr - ps[1].Ptr = 4
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
ps := PT[3]()
ps[3].y := 99
Chk(ps.Size = 24 && ps[2].Ptr - ps[1].Ptr = 8 && NumGet(ps.Ptr, 20, "Int") = 99)
Print("PASS 004")
