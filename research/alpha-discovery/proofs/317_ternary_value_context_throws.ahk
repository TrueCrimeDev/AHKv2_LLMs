;@claim: A ternary whose chosen arm returns no value throws UnsetError in return, an assignment and a fat-arrow body, although a fat arrow that calls the same function directly returns no value.
;@category: changed-behavior
;@source: novel
;@novel-check: grep "=> *\w+ *\? *\w+\(\) *:" and "return \w+ \? \w+\(\) :" in fork docs/alpha, qa/tests and examples found no match
;@mutate: n = 3 => n = 0
#Requires AutoHotkey v2.1-alpha.39
Chk(c) => c ? 0 : ExitApp(14)
U() {
}
G() => 5
R(t) {
    return t ? U() : G()
}
F(t) => t ? U() : G()
T() => U()
n := 0
for fn in [R, F] {
    try
        fn(1)
    catch UnsetError
        n++
}
try
    x := 1 ? U() : G()
catch UnsetError
    n++
Chk(n = 3 && R(0) = 5 && F(0) = 5 && !IsSet(T()))
Print("PASS 317")
