;@claim: CallbackCreate accepts an array signature of parameter classes ending in a "Void" return type.
;@category: builtin
;@source: posts/alpha30-void-and-removals.md
;@mutate: total = 84 => total = 42
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
total := 0
OnValue(n) {
    global total += n * 2
}
cb := CallbackCreate(OnValue, , [Int32, "Void"])
loop 3
    DllCall(cb, "Int", A_Index * 7, "Void")
CallbackFree(cb)
Chk(total = 84)
Print("PASS 020")
