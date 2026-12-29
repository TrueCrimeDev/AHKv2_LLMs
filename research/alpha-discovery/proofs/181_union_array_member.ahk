;@claim: A union block can overlay a typed array on a scalar so the same bytes are read either way.
;@category: struct
;@source: posts/alpha34-unions-enumerable-numput.md
;@mutate: v.bytes[4] = 63 => v.bytes[4] = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Val {
    union {
        f : Float32
        bytes : UInt8[4]
    }
}
v := Val()
v.f := 1.5
Chk(v.Size = 4 && v.bytes[4] = 63 && v.bytes[3] = 192 && v.bytes[1] = 0)
Print("PASS 181")
