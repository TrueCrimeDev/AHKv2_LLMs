;@claim: Indexing a typed array class again creates a two-dimensional array class whose outer length is the last count.
;@category: struct
;@source: novel
;@novel-check: grep "\]\[\d+\]\(" in posts/alpha*, wiki, examples/alpha*, advent found no match
;@mutate: g.Length = 3 => g.Length = 2
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
g := Int32[2][3]()
g[3][2] := 77
Chk(Type(g) = "Int32[2][3]" && g.Size = 24 && g.Length = 3 && g[1].Length = 2 && NumGet(g.Ptr, 20, "Int") = 77)
Print("PASS 104")
