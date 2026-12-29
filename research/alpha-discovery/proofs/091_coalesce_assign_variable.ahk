;@claim: The ??= operator assigns to a variable only when it has no value.
;@category: syntax
;@source: advent/alpha/day3.md
;@mutate: x = 1 => x = 2
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
x ??= 1
x ??= 2
Chk(x = 1)
Print("PASS 091")
