;@claim: A Float32 element keeps only single precision, so 0.1 reads back as 0.10000000149011612.
;@category: struct
;@source: novel
;@novel-check: grep "0\.1000000" in posts, wiki, examples, advent found no match
;@mutate: f[1] = 0.10000000149011612 => f[1] = 0.1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
f := Float32[1]()
f[1] := 0.1
Chk(f[1] = 0.10000000149011612 && f[1] != 0.1)
Print("PASS 107")
