;@claim: In v2.1 mode RegExMatch leaves its output variable unset when nothing matches.
;@category: changed-behavior
;@source: examples/alpha31/04_unset_semantics.ahk
;@mutate: IsSet(m) = 0 => IsSet(m) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
found := RegExMatch("hello", "x", &m)
Chk(found = 0 && IsSet(m) = 0)
Print("PASS 026")
