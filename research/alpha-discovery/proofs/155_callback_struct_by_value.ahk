;@claim: A typed callback can receive a struct by value when the struct class appears in its signature.
;@category: builtin
;@source: novel
;@novel-check: grep "CallbackCreate\([^)]*\[ *(PT|POINT|RECT|\w+\.Ptr)" in posts/alpha*, wiki, examples, advent found no match
;@mutate: r = 42 => r = 30
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
Rcv(p) => p.x + p.y
cb := CallbackCreate(Rcv, , [PT, Int32])
r := DllCall(cb, PT, PT(30, 12), "Int")
CallbackFree(cb)
Chk(r = 42)
Print("PASS 155")
