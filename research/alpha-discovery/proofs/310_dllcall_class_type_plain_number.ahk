;@claim: DllCall accepts a numeric class as a parameter type together with a plain number argument.
;@category: builtin
;@source: novel
;@novel-check: grep "DllCall\([^)]*, Int32, -?\d" in posts/alpha*, wiki, examples, advent found no match
;@mutate: v = 7 => v = -7
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
v := DllCall("msvcrt\abs", Int32, -7, "Int")
Chk(v = 7)
Print("PASS 310")
