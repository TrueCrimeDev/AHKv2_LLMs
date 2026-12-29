;@claim: Struct.At on the Struct base class returns a zero-size anchor view at the given address.
;@category: struct
;@source: posts/alpha37-examples.md
;@mutate: s.Size = 0 => s.Size = 8
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
b := Buffer(8, 0)
s := Struct.At(b.Ptr)
Chk(Type(s) = "Struct" && s.Size = 0 && s.Ptr = b.Ptr)
Print("PASS 121")
