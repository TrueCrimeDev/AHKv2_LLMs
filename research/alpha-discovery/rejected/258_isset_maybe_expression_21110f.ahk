;@claim: IsSet accepts an expression ending in the maybe operator.
;@category: builtin
;@source: fork docs/alpha/v2.1-alpha.26.md
;@mutate: F() = 0 => F() = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
F(a?) => IsSet(a?)
Chk(F() = 0 && F(1) = 1)
Print("PASS 258")
