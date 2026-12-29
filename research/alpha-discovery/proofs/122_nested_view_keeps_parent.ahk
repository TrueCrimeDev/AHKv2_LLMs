;@claim: A nested struct field returned from a function stays valid after the parent variable is gone.
;@category: struct
;@source: posts/alpha27-one-allocation.md
;@mutate: v.x = 44 => v.x = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
struct RC {
    tl : PT
    br : PT
}
G() {
    r := RC()
    r.br.x := 44
    return r.br
}
v := G()
junk := Buffer(256, 255)
Chk(v.x = 44 && Type(v) = "PT")
Print("PASS 122")
