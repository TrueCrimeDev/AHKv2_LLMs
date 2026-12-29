;@claim: GetOwnPropDesc returns no value for a missing property instead of throwing PropertyError.
;@category: changed-behavior
;@source: examples/alpha29/03_builtins_unset.ahk
;@mutate: r = "UnsetError" => r = "PropertyError"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
r := "value"
try d := {}.GetOwnPropDesc("zz")
catch Error as e
    r := Type(e)
Chk(r = "UnsetError")
Print("PASS 226")
