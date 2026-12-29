;@claim: DeleteProp returns no value when the property does not exist, where v2.0 returned an empty string.
;@category: changed-behavior
;@source: examples/alpha29/03_builtins_unset.ahk
;@mutate: r = "unset" => r = "value"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {a: 1}
r := "value"
try v := o.DeleteProp("zz")
catch UnsetError
    r := "unset"
Chk(r = "unset" && o.DeleteProp("a") = 1)
Print("PASS 304")
