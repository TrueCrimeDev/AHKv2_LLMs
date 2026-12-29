;@claim: Calling a struct class with arguments fills its fields in declaration order.
;@category: struct
;@source: posts/alpha37-examples.md
;@mutate: p1.y = 20 => p1.y = 21
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
p1 := PT(10, 20)
Chk(p1.x = 10 && p1.y = 20)
Print("PASS 006")
