;@claim: A named function definition used as an expression both yields the function and defines the name.
;@category: syntax
;@source: novel
;@novel-check: grep ":= \w+\(.*\) \{" in posts/alpha*, wiki, examples, advent found no named function definition used as a value
;@mutate: Mul(2, 3) = 6 => Mul(2, 3) = 5
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
g := Mul(a, b) {
    return a * b
}
Chk(g(4, 5) = 20 && Mul(2, 3) = 6 && g = Mul)
Print("PASS 093")
