;@claim: Map.Get without a default returns no value for a missing key instead of throwing UnsetItemError.
;@category: changed-behavior
;@source: novel
;@novel-check: grep "\.Get\(" in posts/alpha*, wiki, examples/alpha*, advent found no Map.Get miss without a default
;@mutate: r = "UnsetError" => r = "UnsetItemError"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
m := Map("a", 1)
r := "value"
try v := m.Get("zz")
catch Error as e
    r := Type(e)
Chk(r = "UnsetError")
Print("PASS 224")
