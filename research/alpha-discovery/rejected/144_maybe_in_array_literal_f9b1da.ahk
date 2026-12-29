;@claim: A parenthesised maybe-variable inside an array literal produces an empty slot.
;@category: unset
;@source: novel
;@novel-check: grep "\[\(\w+\?\)\]" in posts/alpha*, wiki, examples, advent found no match
;@mutate: z.Has(2) = 0 => z.Has(2) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
z := [1, (yy?), 3]
Chk(z.Length = 3 && z.Has(2) = 0 && z[3] = 3)
Print("PASS 144")
