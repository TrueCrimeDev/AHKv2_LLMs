;@claim: A typed array class cannot have zero elements, and asking for one throws ValueError.
;@category: error
;@source: novel
;@novel-check: grep "\[0\]\(" in posts/alpha*, wiki, examples/alpha*, advent found no match
;@mutate: r = "ValueError" => r = "made"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
r := "made"
try z := Int32[0]
catch Error as e
    r := Type(e)
Chk(r = "ValueError")
Print("PASS 105")
