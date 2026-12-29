;@claim: DllCall accepts a numeric class as the return type and returns a plain Integer.
;@category: builtin
;@source: novel
;@novel-check: grep "DllCall\(.*, *(Int32|Int64)\)" in posts/alpha*, wiki, examples, advent found no match
;@mutate: v = 5 => v = -5
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
v := DllCall("msvcrt\abs", "Int", -5, Int32)
Chk(v = 5 && Type(v) = "Integer")
Print("PASS 120")
