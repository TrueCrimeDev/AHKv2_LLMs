;@claim: A view of a different element type over the same memory reinterprets the bytes, exposing a float's bit pattern.
;@category: struct
;@source: novel
;@novel-check: grep for a typed array view laid over another typed array in posts/alpha*, wiki, examples, advent found none
;@mutate: bits[1] = 0x3F800000 => bits[1] = 1
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
f := Float32[1]()
f[1] := 1.0
bits := UInt32[1].At(f.Ptr)
bytes := UInt8[4].At(f.Ptr)
Chk(bits[1] = 0x3F800000 && bytes[4] = 0x3F && bytes[1] = 0)
Print("PASS 218")
