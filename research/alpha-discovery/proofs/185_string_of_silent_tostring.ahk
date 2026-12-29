;@claim: String() of an object whose ToString returns nothing yields no value.
;@category: unset
;@source: examples/alpha30/04_small_fixes.ahk
;@mutate: r = "unset" => r = "value"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class Silent {
    ToString() {
    }
}
r := "value"
try s := String(Silent())
catch UnsetError
    r := "unset"
Chk(r = "unset")
Print("PASS 185")
