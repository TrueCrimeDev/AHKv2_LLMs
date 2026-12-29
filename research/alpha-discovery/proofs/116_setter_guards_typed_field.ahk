;@claim: A struct property with a setter can validate values before storing them in a typed backing field.
;@category: struct
;@source: novel
;@novel-check: grep "set =>" in posts/alpha*, wiki, examples/alpha*, advent matched only ordinary classes, no setter on a struct
;@mutate: q._v = 100 => q._v = 250
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Pct {
    _v : Int32
    Value {
        get => this._v
        set => this._v := Min(100, Max(0, value))
    }
}
q := Pct()
q.Value := 250
Chk(q.Value = 100 && q._v = 100 && q.Size = 4)
Print("PASS 116")
