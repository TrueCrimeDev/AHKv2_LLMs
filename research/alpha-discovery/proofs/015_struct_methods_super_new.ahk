;@claim: A struct body can hold methods and computed properties, and its __New can forward field values to super.__New.
;@category: struct
;@source: posts/alpha37-examples.md
;@mutate: s.Length = 60 => s.Length = 61
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Span {
    lo : Int32
    hi : Int32
    __New(a, b) {
        super.__New(Min(a, b), Max(a, b))
    }
    Length => this.hi - this.lo
}
s := Span(90, 30)
Chk(s.lo = 30 && s.hi = 90 && s.Length = 60)
Print("PASS 015")
