;@claim: In v2.1 mode indexing an Array with a non-numeric string or object throws TypeError instead of IndexError, while numeric strings still convert.
;@category: changed-behavior
;@source: fork docs/alpha/v2.1-alpha.35.md
;@mutate: e1 = "TypeError" => e1 = "IndexError"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
a := [10, 20, 30]
e1 := "", e2 := ""
try v := a[""]
catch Error as e
    e1 := Type(e)
try v := a[{}]
catch Error as e
    e2 := Type(e)
Chk(e1 = "TypeError" && e2 = "TypeError" && a["2"] = 20)
Print("PASS 364")
