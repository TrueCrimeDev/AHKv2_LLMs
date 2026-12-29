;@claim: In v2.1 mode Map.Delete on a missing key returns no value instead of throwing UnsetItemError.
;@category: changed-behavior
;@source: novel
;@novel-check: grep "Map\.Delete|Map\.Prototype\.Delete" in posts, wiki, examples, docs/alpha and qa/tests found no match describing unset return on a missing key
;@mutate: err = "UnsetError" => err = "UnsetItemError"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
m := Map("a", 1)
r1 := m.Delete("a")
err := "value"
try v := m.Delete("missing")
catch Error as e
    err := Type(e)
Chk(r1 = 1 && err = "UnsetError")
Print("PASS 360")
