;@claim: A union block can hold nested structs, and the union takes the size and alignment of its largest member.
;@category: struct
;@source: posts/alpha34-unions-enumerable-numput.md
;@mutate: inp.mi.dx = 0x41 => inp.mi.dx = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct MI {
    dx : Int32
    dy : Int32
    extra : IntPtr
}
struct KI {
    vk : UInt16
    scan : UInt16
}
struct INP {
    type : UInt32
    union {
        mi : MI
        ki : KI
    }
}
inp := INP()
inp.ki.vk := 0x41
Chk(inp.Size = (A_PtrSize = 8 ? 24 : 16) && inp.mi.dx = 0x41)
Print("PASS 182")
