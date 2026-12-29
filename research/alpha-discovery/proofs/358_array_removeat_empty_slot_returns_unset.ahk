;@claim: In v2.1 mode Array.RemoveAt on an empty slot returns no value instead of an empty string, so assigning its result throws UnsetError.
;@category: changed-behavior
;@source: fork docs/alpha/v2.1-alpha.29.md
;@mutate: err = "UnsetError" => err = "String"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
a := [1, , 3]
err := "value"
try v := a.RemoveAt(2)
catch Error as e
    err := Type(e)
Chk(err = "UnsetError" && a.Length = 2 && a[2] = 3)
Print("PASS 358")
