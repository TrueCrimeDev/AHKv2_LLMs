;@claim: A numeric class view made with At reads and writes the underlying memory through __Value.
;@category: struct
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: NumGet(b, "Double") = 5.0 => NumGet(b, "Double") = 2.5
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
b := Buffer(8, 0)
NumPut("Double", 2.5, b)
d := Float64.At(b)
d.__Value *= 2
Chk(NumGet(b, "Double") = 5.0 && Type(d) = "Float64")
Print("PASS 129")
