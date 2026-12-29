;@claim: A struct can extend another struct, and the derived fields follow the base fields in memory.
;@category: struct
;@source: wiki/ahk2-wiki.md
;@mutate: NumGet(c.Ptr, 8, "Int") = 5 => NumGet(c.Ptr, 8, "Int") = 6
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
struct PT3 extends PT {
    z : Int32
}
c := PT3()
c.x := 1, c.z := 5
Chk(c.Size = 12 && NumGet(c.Ptr, 8, "Int") = 5 && c is PT)
Print("PASS 005")
