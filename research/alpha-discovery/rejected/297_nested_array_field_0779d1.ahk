;@claim: A struct field can be a two-dimensional typed array stored inline.
;@category: struct
;@source: novel
;@novel-check: grep "\]\[\d+\]" in posts/alpha*, wiki, examples, advent found no match
;@mutate: NumGet(s.Ptr, 8, "Int") = 9 => NumGet(s.Ptr, 8, "Int") = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Grid {
    cells : Int32[2][2]
}
s := Grid()
s.cells[2][1] := 9
Chk(s.Size = 16 && NumGet(s.Ptr, 8, "Int") = 9)
Print("PASS 297")
