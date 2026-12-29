;@claim: A typed array can be sorted in place by msvcrt qsort using a cdecl callback with a typed signature.
;@category: builtin
;@source: novel
;@novel-check: grep "qsort" in posts, wiki, examples, advent found no match
;@mutate: = "3,7,19,25,42" => = "42,7,19,3,25"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
a := Int32[5]()
for i, v in [42, 7, 19, 3, 25]
    a[i] := v
Cmp(p1, p2) => NumGet(p1, "Int") - NumGet(p2, "Int")
cb := CallbackCreate(Cmp, "C", [IntPtr, IntPtr, Int32])
DllCall("msvcrt\qsort", "Ptr", a, "UPtr", 5, "UPtr", 4, "Ptr", cb, "Cdecl")
CallbackFree(cb)
Chk(a[1] "," a[2] "," a[3] "," a[4] "," a[5] = "3,7,19,25,42")
Print("PASS 126")
