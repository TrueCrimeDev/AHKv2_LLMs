;@claim: In v2.1 mode reading Any.Prototype.Base returns no value instead of an empty string.
;@category: changed-behavior
;@source: fork docs/alpha/v2.1-alpha.29.md
;@mutate: err = "UnsetError" => err = "String"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
err := "value"
try b := Any.Prototype.Base
catch Error as e
    err := Type(e)
Chk(err = "UnsetError")
Print("PASS 361")
