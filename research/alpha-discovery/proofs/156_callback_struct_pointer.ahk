;@claim: A typed callback whose signature names StructClass.Ptr receives a struct view of the pointed-to memory.
;@category: builtin
;@source: novel
;@novel-check: grep "CallbackCreate\([^)]*\[ *(PT|POINT|RECT|\w+\.Ptr)" in posts/alpha*, wiki, examples, advent found no match
;@mutate: res = "PT:8" => res = "Integer:8"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
res := ""
Got(q) {
    global res := Type(q) ":" q.x
}
cb := CallbackCreate(Got, , [PT.Ptr, "Void"])
w := PT(8, 9)
DllCall(cb, "Ptr", w, "Void")
CallbackFree(cb)
Chk(res = "PT:8")
Print("PASS 156")
