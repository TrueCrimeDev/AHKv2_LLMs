;@claim: NumGet and NumPut throw ValueError when given a numeric subclass created with Class(Int32) or a field-bearing Struct class as the type.
;@category: error
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: n = 3 => n = 2
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
MyInt := Class("MyInt", Int32)
struct P2 {
    x : Int32
}
buf := Buffer(8, 0)
n := 0
for fn in [() => NumGet(buf, MyInt), () => NumGet(buf, P2), () => NumPut(MyInt, 1, buf)] {
    try fn()
    catch ValueError
        n++
}
Chk(n = 3)
Print("PASS 343")
