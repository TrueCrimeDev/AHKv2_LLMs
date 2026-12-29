;@claim: A struct instance refuses new own properties with PropertyError.
;@category: error
;@source: posts/alpha36-data-views.md
;@mutate: r = "PropertyError" => r = "accepted"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
w := PT()
r := "accepted"
try w.foo := 1
catch Error as e
    r := Type(e)
Chk(r = "PropertyError")
Print("PASS 053")
