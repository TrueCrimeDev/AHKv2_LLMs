;@claim: Calling a parenthesised maybe-variable skips the call and yields no value when the variable is unset.
;@category: syntax
;@source: posts/alpha30-void-and-removals.md
;@mutate: Run2() = "nocb" => Run2() = "cb"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Run2(cb?) => (cb?)(3) ?? "nocb"
Chk(Run2() = "nocb" && Run2(x => x * 2) = 6)
Print("PASS 031")
