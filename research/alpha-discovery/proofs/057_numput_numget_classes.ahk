;@claim: NumPut and NumGet accept numeric classes in place of type strings.
;@category: builtin
;@source: posts/alpha34-unions-enumerable-numput.md
;@mutate: NumGet(b, 4, Float32) = 2.5 => NumGet(b, 4, Float32) = 3.5
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
b := Buffer(12, 0)
NumPut(Int32, -7, Float32, 2.5, UInt32, 0xFFFFFFFF, b)
Chk(NumGet(b, Int32) = -7 && NumGet(b, 4, Float32) = 2.5 && NumGet(b, 8, UInt32) = 4294967295)
Print("PASS 057")
