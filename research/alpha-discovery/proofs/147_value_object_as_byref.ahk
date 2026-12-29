;@claim: An object with a __Value property can be passed where a ByRef parameter is expected, and assignments go through __Value.
;@category: syntax
;@source: examples/alpha31/05_struct_and_property_fixes.ahk
;@mutate: c1._v = 11 => c1._v = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class Cell {
    __New(v) => this._v := v
    __Value {
        get => this._v
        set => this._v := value
    }
}
c1 := Cell(1)
Inc(&v) => v += 10
Inc(c1)
Chk(c1._v = 11)
Print("PASS 147")
