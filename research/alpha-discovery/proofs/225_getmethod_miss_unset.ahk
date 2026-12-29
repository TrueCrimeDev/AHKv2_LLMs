;@claim: GetMethod returns no value for a missing method instead of throwing MethodError.
;@category: changed-behavior
;@source: examples/alpha29/03_builtins_unset.ahk
;@mutate: r = "UnsetError" => r = "MethodError"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
r := "value"
try f := GetMethod({}, "nope")
catch Error as e
    r := Type(e)
Chk(r = "UnsetError")
Print("PASS 225")
