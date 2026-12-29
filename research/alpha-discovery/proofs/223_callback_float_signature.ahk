;@claim: A typed callback signature can use Float64 for parameters and the return value.
;@category: builtin
;@source: wiki/ahk2-wiki.md
;@mutate: r = 3.75 => r = 3
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Sum(a, b) => a + b
cb := CallbackCreate(Sum, , [Float64, Float64, Float64])
r := DllCall(cb, "Double", 1.5, "Double", 2.25, "Double")
CallbackFree(cb)
Chk(r = 3.75)
Print("PASS 223")
