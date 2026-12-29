;@claim: A UInt32 element assigned -1 reads back as 4294967295, while Int32 assigned 2147483648 reads back negative.
;@category: struct
;@source: novel
;@novel-check: grep "4294967295" in posts/alpha*, wiki, examples/alpha*, advent matched only NumGet examples, not typed elements
;@mutate: u[1] = 4294967295 => u[1] = -1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
u := UInt32[1](), i := Int32[1]()
u[1] := -1, i[1] := 2147483648
Chk(u[1] = 4294967295 && i[1] = -2147483648)
Print("PASS 108")
