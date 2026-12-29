;@claim: A standalone ternary can pair a call that returns no value with a plain value in the other arm; alpha.39 threw UnsetError when the call ran.
;@category: syntax
;@source: novel
;@novel-check: grep "^\s*\(.*\?.*\(.*\) *: *\w+\)\s*$" in fork docs/alpha, qa/tests and examples found no statement of this shape
;@mutate: log = "a" => log = "ab"
#Requires AutoHotkey v2.1-alpha.40
Chk(c) => c ? 0 : ExitApp(14)
log := ""
Note(s) {
    global log .= s
}
t := 1
t ? Note("a") : 0
(!t ? Note("b") : 0)
Chk(!IsSet(Note("")) && log = "a")
Print("PASS 316")
