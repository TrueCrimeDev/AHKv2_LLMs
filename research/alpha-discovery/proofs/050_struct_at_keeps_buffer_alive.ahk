;@claim: A struct view made with At from a Buffer keeps that Buffer alive after the creating function returns.
;@category: struct
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: v.x = 321 => v.x = 0
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
Mk() {
    b := Buffer(4, 0)
    NumPut("Int", 321, b)
    return PT.At(b)
}
v := Mk()
junk := Buffer(4096, 255)
Chk(v.x = 321)
Print("PASS 050")
