;@claim: A struct can contain more than one union block, each overlaying its own members in sequence.
;@category: struct
;@source: novel
;@novel-check: grep for a struct with two union blocks in posts/alpha*, wiki, examples, advent found none
;@mutate: v.d[2] = 0x12 => v.d[2] = 0x34
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Two {
    union {
        a : Int32
        b : Float32
    }
    union {
        c2 : UInt16
        d : UInt8[2]
    }
}
v := Two()
v.b := 1.0, v.c2 := 0x1234
Chk(v.Size = 8 && v.a = 0x3F800000 && v.d[1] = 0x34 && v.d[2] = 0x12)
Print("PASS 298")
