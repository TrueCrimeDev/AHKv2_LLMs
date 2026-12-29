;@claim: A standalone ternary accepts unset as an arm, which gives a one-line conditional call to a function that returns no value.
;@category: syntax
;@source: novel
;@novel-check: grep "\? *[\w.]+\([^)]*\) *: *unset" in fork docs/alpha, qa/tests and examples found no match
;@mutate: log = "big" => log = "bigneg"
#Requires AutoHotkey v2.1-alpha.40
Chk(c) => c ? 0 : ExitApp(14)
log := ""
Warn(s) {
    global log .= s
}
x := 150
(x > 100) ? Warn("big") : unset
(x < 0) ? Warn("neg") : unset
Chk(!IsSet(Warn("")) && log = "big")
Print("PASS 315")
