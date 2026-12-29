;@claim: A typed callback that returns a struct over 8 bytes reads mixed Float32 and Float64 parameters from the registers of their shifted argument slots.
;@category: builtin
;@source: fork qa/tests/test_alpha40.ahk
;@mutate: r.z = 3.5 => r.z = 2.5
#Requires AutoHotkey v2.1-alpha.40
Chk(c) => c ? 0 : ExitApp(14)
struct V3 {
    x : Float32
    y : Float32
    z : Float32
    w : Int32
}
cb := CallbackCreate((i, f, g, h) => V3(f, g, h, i), , [Int32, Float32, Float64, Float32, V3])
r := DllCall(cb, Int32, 9, Float32, 1.5, Float64, 2.5, Float32, 3.5, V3)
CallbackFree(cb)
Chk(r.x = 1.5 && r.y = 2.5 && r.z = 3.5 && r.w = 9)
Print("PASS 324")
