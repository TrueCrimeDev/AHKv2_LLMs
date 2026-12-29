;@claim: IsSet accepts a function call and reports whether the call returned a value.
;@category: builtin
;@source: posts/alpha37-examples.md
;@mutate: IsSet(F()) = 0 => IsSet(F()) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
F() {
}
G() => 0
Chk(IsSet(F()) = 0 && IsSet(G()) = 1)
Print("PASS 034")
