;@claim: A struct field typed as another struct is embedded inline at a computed offset.
;@category: struct
;@source: posts/alpha27-one-allocation.md
;@mutate: r.br.Ptr - r.Ptr = 8 => r.br.Ptr - r.Ptr = 16
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
struct RC {
    tl : PT
    br : PT
}
r := RC()
r.br.x := 30
Chk(r.Size = 16 && r.br.Ptr - r.Ptr = 8 && NumGet(r.Ptr, 8, "Int") = 30)
Print("PASS 002")
