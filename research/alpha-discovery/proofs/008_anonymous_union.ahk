;@claim: A union block inside a struct overlays its members at a single offset.
;@category: struct
;@source: posts/alpha34-unions-enumerable-numput.md
;@mutate: v.i = 0x3FC00000 => v.i = 0x3FC00001
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Val {
    kind : Int32
    union {
        i : Int32
        f : Float32
    }
}
v := Val()
v.f := 1.5
Chk(v.Size = 8 && v.i = 0x3FC00000)
Print("PASS 008")
