;@claim: Assigning a parenthesised maybe-variable that is unset clears the target variable without an error.
;@category: unset
;@source: novel
;@novel-check: grep ":= *\(\w+\?\)" in posts/alpha*, wiki, examples, advent found no match
;@mutate: IsSet(w) = 0 => IsSet(w) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
w := 5
w := (yy?)
Chk(IsSet(w) = 0)
Print("PASS 143")
