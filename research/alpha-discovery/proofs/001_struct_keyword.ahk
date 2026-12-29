;@claim: The struct keyword defines a class with typed fields laid out in memory.
;@category: struct
;@source: posts/alpha22-structs.md
;@mutate: a.Size = 8 => a.Size = 9
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
a := PT()
a.x := 7, a.y := -3
Chk(a.Size = 8 && a.x = 7 && NumGet(a.Ptr, 4, "Int") = -3)
Print("PASS 001")
