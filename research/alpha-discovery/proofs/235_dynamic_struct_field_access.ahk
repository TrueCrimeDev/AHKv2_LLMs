;@claim: Typed struct fields can be read and written through dynamic property names.
;@category: struct
;@source: novel
;@novel-check: grep "\.%\w+% :=" in posts/alpha*, wiki, examples, advent found no struct instance target
;@mutate: p.x = 50 => p.x = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
p := PT(1, 2)
total := 0
for name in ["x", "y"]
    p.%name% := 50, total += p.%name%
Chk(p.x = 50 && total = 100 && NumGet(p.Ptr, 4, "Int") = 50)
Print("PASS 235")
