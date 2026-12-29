;@claim: In v2.1 mode Array.Get without a default returns no value for an empty slot instead of throwing UnsetItemError.
;@category: changed-behavior
;@source: novel
;@novel-check: grep "Array\.Get|Array\.Prototype\.Get" in posts, wiki, examples, docs/alpha and qa/tests found no match describing unset return on an empty slot
;@mutate: err = "UnsetError" => err = "UnsetItemError"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
a := [10, , 30]
err := "value"
try v := a.Get(2)
catch Error as e
    err := Type(e)
Chk(err = "UnsetError" && a.Get(2, "def") = "def")
Print("PASS 359")
