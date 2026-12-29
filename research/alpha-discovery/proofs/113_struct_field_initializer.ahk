;@claim: A typed struct field can carry a default initializer.
;@category: struct
;@source: novel
;@novel-check: grep ": (U?Int\d+|Float\d+) :=" in posts, wiki, examples, advent found no match
;@mutate: q.a = 5 => q.a = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct DF {
    a : Int32 := 5
    b : Int32
}
q := DF()
Chk(q.a = 5 && q.b = 0 && NumGet(q.Ptr, "Int") = 5)
Print("PASS 113")
