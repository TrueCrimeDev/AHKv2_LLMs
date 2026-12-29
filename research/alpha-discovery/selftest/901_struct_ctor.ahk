;@claim: Calling a struct class with arguments fills its fields in declaration order.
;@category: struct
;@source: examples/alpha37/01_struct_constructors.ahk
;@mutate: pt.y = 20 => pt.y = 21
;@expect: accept
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct POINT {
    x : Int32
    y : Int32
}
pt := POINT(10, 20)
Chk(pt.x = 10 && pt.y = 20)
Print("PASS 901")
