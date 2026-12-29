;@claim: A typed callback can return a struct by value when a struct class is the last entry of its signature.
;@category: builtin
;@source: novel
;@novel-check: grep "CallbackCreate\([^)]*, *(PT|POINT|RECT)\]" in posts/alpha*, wiki, examples, advent found no match
;@mutate: r.y = 10 => r.y = 5
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
Mk(n) => PT(n, n * 2)
cb := CallbackCreate(Mk, , [Int32, PT])
r := DllCall(cb, "Int", 5, PT)
CallbackFree(cb)
Chk(Type(r) = "PT" && r.x = 5 && r.y = 10)
Print("PASS 222")
