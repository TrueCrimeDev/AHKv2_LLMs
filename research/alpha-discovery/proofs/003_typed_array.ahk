;@claim: Indexing a numeric class with a count creates a typed array class with Length, Size and negative indexing.
;@category: struct
;@source: posts/alpha23-numeric-types.md
;@mutate: a[-1] = 20 => a[-1] = 10
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
a := Int32[4]()
a[1] := 10, a[4] := 20
Chk(a.Length = 4 && a.Size = 16 && a[-1] = 20 && NumGet(a.Ptr, 12, "Int") = 20)
Print("PASS 003")
