;@claim: Assigning a struct prototype as the Base of an ordinary object throws ValueError.
;@category: error
;@source: examples/alpha27/03_base_is_fixed.ahk
;@mutate: r = "ValueError" => r = "rebased"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
o := {}
r := "rebased"
try o.Base := PT.Prototype
catch Error as e
    r := Type(e)
Chk(r = "ValueError")
Print("PASS 187")
