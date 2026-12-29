;@claim: Storing an out-of-range integer in a narrow typed element wraps silently instead of throwing.
;@category: struct
;@source: novel
;@novel-check: grep "wrap|truncat" in posts, wiki, examples, advent matched only benchmark posts about text wrapping
;@mutate: a[1] = 44 => a[1] = 300
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
a := UInt8[1]()
a[1] := 300
b := Int8[1]()
b[1] := 200
Chk(a[1] = 44 && b[1] = -56)
Print("PASS 048")
