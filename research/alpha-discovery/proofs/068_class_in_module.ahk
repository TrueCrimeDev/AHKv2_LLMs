;@claim: A class defined in a module is constructed through the module object and works with the is operator.
;@category: module
;@source: posts/alpha31-modules-export-everything.md
;@mutate: p.x = 4 => p.x = 5
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module Geo
class Pt {
    __New(x) => this.x := x
}
#Module __Main
#Import Geo
p := Geo.Pt(4)
Chk(p.x = 4 && Type(p) = "Pt" && p is Geo.Pt)
Print("PASS 068")
