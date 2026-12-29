;@claim: Struct fields are aligned to their own size and the struct is padded to its largest alignment.
;@category: struct
;@source: advent/alpha/intro.md
;@mutate: q.Size = 24 => q.Size = 10
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct AL {
    a : Int8
    b : Int64
    c : Int8
}
q := AL()
q.b := -1
Chk(q.Size = 24 && NumGet(q.Ptr, 8, "Int64") = -1)
Print("PASS 136")
