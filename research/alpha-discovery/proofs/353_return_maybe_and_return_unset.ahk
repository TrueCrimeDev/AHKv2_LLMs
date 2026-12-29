;@claim: Explicit return (a?) and return unset yield no value to callers while still allowing standalone calls without throwing.
;@category: unset
;@source: fork docs/alpha/v2.1-alpha.29.md
;@mutate: IsSet(F()) = 0 => IsSet(F()) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
F(a?) {
    return (a?)
}
G() {
    return unset
}
F()
G()
Chk(IsSet(F()) = 0 && F(9) = 9 && IsSet(G()) = 0)
Print("PASS 353")
