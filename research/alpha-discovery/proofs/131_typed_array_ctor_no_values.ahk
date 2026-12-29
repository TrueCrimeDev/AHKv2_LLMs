;@claim: A typed array class constructor does not accept element values and throws "Invalid number of parameters."
;@category: error
;@source: novel
;@novel-check: grep "\]\([0-9]" in posts/alpha*, wiki, examples, advent found no typed array constructed with values
;@mutate: r = "Invalid number of parameters." => r = "filled"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
r := "filled"
try a := Int32[3](1, 2, 3)
catch Error as e
    r := e.Message
Chk(r = "Invalid number of parameters.")
Print("PASS 131")
