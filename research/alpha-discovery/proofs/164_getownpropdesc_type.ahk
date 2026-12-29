;@claim: GetOwnPropDesc on a typed property returns a descriptor whose Type is the numeric class.
;@category: builtin
;@source: fork docs/alpha/v2.1-alpha.24.md
;@mutate: d.Type = UInt16 => d.Type = UInt8
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class Px {
    r : UInt8
    g : UInt16
}
d := Px.Prototype.GetOwnPropDesc("g")
Chk(d.Type = UInt16 && d.HasOwnProp("Value") = 0)
Print("PASS 164")
