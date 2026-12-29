;@claim: NumPut accepts multiple heterogeneous numeric class pairs in a single call and NumGet reads each back with its class.
;@category: builtin
;@source: fork docs/alpha/v2.1-alpha.34.md
;@mutate: NumGet(buf, 4, Float32) = 2.5 => NumGet(buf, 4, Float32) = 3.5
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
buf := Buffer(16, 0)
NumPut(Int32, -7, Float32, 2.5, Int64, 0x1122334455, buf)
Chk(NumGet(buf, 0, Int32) = -7 && NumGet(buf, 4, Float32) = 2.5 && NumGet(buf, 8, Int64) = 0x1122334455)
Print("PASS 388")
