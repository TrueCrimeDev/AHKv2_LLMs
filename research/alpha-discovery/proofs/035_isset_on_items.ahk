;@claim: IsSet accepts array and Map item access and returns 0 for an empty slot or a missing key without throwing.
;@category: builtin
;@source: novel
;@novel-check: grep "IsSet\([^)]*\[" in posts, wiki, examples, advent and fork docs/alpha found no match
;@mutate: IsSet(m["k"]) = 0 => IsSet(m["k"]) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
a := [1, unset]
m := Map("j", 1)
Chk(IsSet(a[1]) = 1 && IsSet(a[2]) = 0 && IsSet(m["k"]) = 0 && IsSet(m["j"]) = 1)
Print("PASS 035")
