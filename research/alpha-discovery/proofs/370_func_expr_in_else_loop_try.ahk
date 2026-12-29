;@claim: Block-bodied function expressions are accepted in the single-statement bodies of else, loop and try.
;@category: syntax
;@source: fork docs/alpha/v2.1-alpha.39.md
;@mutate: res = "else:6:try" => res = "if:6:try"
#Requires AutoHotkey v2.1-alpha.39
Chk(c) => c ? 0 : ExitApp(14)
if 0
    f := () {
        return "if"
    }
else
    f := () {
        return "else"
    }
loop 2
    g := (n) {
        return n * 2
    }
try
    h := () {
        return "try"
    }
res := f() ":" g(3) ":" h()
Chk(res = "else:6:try")
Print("PASS 370")
