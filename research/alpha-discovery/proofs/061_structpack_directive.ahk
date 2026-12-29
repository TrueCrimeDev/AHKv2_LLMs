;@claim: The #StructPack directive sets the packing for the struct definitions that follow it.
;@category: struct
;@source: advent/alpha/day1.md
;@mutate: P2().Size = 6 => P2().Size = 8
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct D1 {
    a : Int8
    b : Int32
}
#StructPack 1
struct P1 {
    a : Int8
    b : Int32
}
#StructPack 2
struct P2 {
    a : Int8
    b : Int32
}
Chk(D1().Size = 8 && P1().Size = 5 && P2().Size = 6)
Print("PASS 061")
