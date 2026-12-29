;@claim: A named function expression returned from an outer function captures outer locals as a closure while recursing on its own name and preserving Name.
;@category: syntax
;@source: novel
;@novel-check: grep "return\s+[A-Z]\w*\([^)]*\)\s*\{" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: f2(4) = 20 => f2(4) = 10
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
MakeAcc(mul) {
    return Step(n) {
        return n <= 0 ? 0 : n * mul + Step(n - 1)
    }
}
f2 := MakeAcc(2)
f3 := MakeAcc(3)
Chk(f2(4) = 20 && f3(4) = 30 && f2.Name = "Step")
Print("PASS 371")
