;@claim: A typed CallbackCreate signature whose last entry is a numeric class returns that value to the native caller.
;@category: builtin
;@source: posts/alpha24-callbacks-unions.md
;@mutate: r = 42 => r = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Add3(a, b) => a + b
cb := CallbackCreate(Add3, , [Int32, Int32, Int32])
r := DllCall(cb, "Int", 2, "Int", 40, "Int")
CallbackFree(cb)
Chk(r = 42)
Print("PASS 125")
