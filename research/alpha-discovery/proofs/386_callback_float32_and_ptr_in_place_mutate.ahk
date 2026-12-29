;@claim: Typed callbacks support Float32 parameters and return values, and a StructClass.Ptr callback parameter can mutate the caller's struct fields in place.
;@category: builtin
;@source: novel
;@novel-check: grep "CallbackCreate[^\n]*\.Ptr" in posts, wiki, examples, docs/alpha and qa/tests found no proof mutating caller struct fields in place through a Ptr callback parameter
;@mutate: pr.a = 15 && pr.b = 12 => pr.a = 5 && pr.b = 6
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
cbF32 := CallbackCreate((a, b) => a + b, , [Float32, Float32, Float32])
rF32 := Round(DllCall(cbF32, Float32, 1.25, Float32, 2.5, Float32), 2)
CallbackFree(cbF32)
struct Pair2 {
    a : Int32
    b : Int32
}
cbMut := CallbackCreate((p) => (p.a += 10, p.b *= 2, 1), , [Pair2.Ptr, Int32])
pr := Pair2(5, 6)
DllCall(cbMut, Pair2.Ptr, pr, Int32)
CallbackFree(cbMut)
Chk(rF32 = 3.75 && pr.a = 15 && pr.b = 12)
Print("PASS 386")
