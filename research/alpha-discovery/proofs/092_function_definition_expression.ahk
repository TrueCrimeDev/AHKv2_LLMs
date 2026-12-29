;@claim: An anonymous function with a block body can be written as an expression and assigned to a variable.
;@category: syntax
;@source: posts/alpha-tricks.md
;@mutate: f(2, 3) = 5 => f(2, 3) = 6
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
f := (a, b) {
    total := a + b
    return total
}
Chk(f(2, 3) = 5)
Print("PASS 092")
