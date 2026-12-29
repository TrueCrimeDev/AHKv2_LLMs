;@claim: DllCall passes five integer arguments intact to a function that returns a 16-byte struct through a hidden return pointer.
;@category: builtin
;@source: fork qa/tests/test_alpha40.ahk
;@mutate: r.b = 90 => r.b = 50
#Requires AutoHotkey v2.1-alpha.40
Chk(c) => c ? 0 : ExitApp(14)
struct Pair {
    a : Float64
    b : Float64
}
cb := CallbackCreate((p1, p2, p3, p4, p5) => Pair(p1 + p2 + p3, p4 + p5), , [Int64, Int64, Int64, Int64, Int64, Pair])
r := DllCall(cb, Int64, 1, Int64, 2, Int64, 3, Int64, 40, Int64, 50, Pair)
CallbackFree(cb)
Chk(r.a = 6 && r.b = 90)
Print("PASS 323")
