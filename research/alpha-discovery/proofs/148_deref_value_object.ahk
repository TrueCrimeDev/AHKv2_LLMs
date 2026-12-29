;@claim: Dereferencing an object that has a __Value property with percent signs reads and writes through that property.
;@category: syntax
;@source: examples/alpha31/05_struct_and_property_fixes.ahk
;@mutate: c1._v = 50 => c1._v = 1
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
%c1% := 50
Chk(c1._v = 50 && %c1% + 1 = 51)
Print("PASS 148")
