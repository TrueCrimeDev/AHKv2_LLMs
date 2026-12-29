;@claim: Passing two struct instances as Ptr arguments to RtlMoveMemory copies one into the other, giving an independent copy.
;@category: builtin
;@source: novel
;@novel-check: grep "RtlMoveMemory|memcpy" in posts, wiki, examples, advent found no match
;@mutate: a.x = 3 => a.x = 30
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
a := PT(3, 4), b := PT()
DllCall("RtlMoveMemory", "Ptr", b, "Ptr", a, "UPtr", a.Size)
b.x := 30
Chk(b.y = 4 && a.x = 3 && b.x = 30)
Print("PASS 127")
