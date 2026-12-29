;@claim: Asking for the same typed array class twice returns the same class object, whose prototype derives from Struct.Array.
;@category: struct
;@source: novel
;@novel-check: grep "Struct.Array" in posts/alpha*, wiki, examples/alpha*, advent found no match
;@mutate: = "Struct.Array" => = "Struct"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Chk(Int32[4] = Int32[4] && Int32[4] != Int32[5] && Int32[4].Prototype.Base.__Class = "Struct.Array")
Print("PASS 106")
