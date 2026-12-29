;@claim: Both ++(x?) and (x?)++ short-circuit to no value without throwing and leave x unset, while incrementing a set variable normally.
;@category: unset
;@source: novel
;@novel-check: grep "\+\+\s*\([^)]*\?\)|\([^)]*\?\)\s*\+\+" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: r3 = 5 && y = 6 => r3 = 6 && y = 6
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
x := unset
y := 5
r1 := ((x?)++) ?? "U"
r2 := (++(x?)) ?? "U"
r3 := ((y?)++) ?? "U"
Chk(r1 = "U" && r2 = "U" && r3 = 5 && y = 6 && !IsSet(x))
Print("PASS 356")
