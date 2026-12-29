;@claim: The & operator on a typed struct field yields a reference that a ByRef parameter can write through.
;@category: struct
;@source: novel
;@novel-check: grep "&\w+\.\w+" in posts/alpha*, wiki, examples, advent matched only module variables and plain objects
;@mutate: NumGet(p.Ptr, "Int") = 2 => NumGet(p.Ptr, "Int") = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
Inc(&v) => v += 1
p := PT(1, 2)
Inc(&p.x)
Chk(p.x = 2 && NumGet(p.Ptr, "Int") = 2)
Print("PASS 236")
