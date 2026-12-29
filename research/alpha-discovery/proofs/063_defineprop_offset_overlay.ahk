;@claim: DefineProp with Type and Offset overlays a typed field on existing struct bytes.
;@category: struct
;@source: posts/alpha24-callbacks-unions.md
;@mutate: v.raw = -4611686018427387904 => v.raw = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct F64 {
    raw : Int64
}
DefineProp(F64.Prototype, "f", {Type: Float64, Offset: 0})
v := F64()
v.f := -2.0
Chk(v.raw = -4611686018427387904 && v.Size = 8)
Print("PASS 063")
