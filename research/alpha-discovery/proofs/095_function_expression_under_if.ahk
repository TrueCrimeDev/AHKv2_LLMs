;@claim: A function definition expression is allowed in the single-statement body of an if.
;@category: syntax
;@source: fork docs/alpha/v2.1-alpha.39.md
;@mutate: h(4) = 8 => h(4) = 4
#Requires AutoHotkey v2.1-alpha.39
Chk(c) => c ? 0 : ExitApp(14)
if true
    h := (x) {
        return x * 2
    }
Chk(h(4) = 8)
Print("PASS 095")
