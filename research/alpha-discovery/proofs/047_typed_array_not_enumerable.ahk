;@claim: A typed array cannot be used in a for loop and throws TypeError "Value not enumerable."
;@category: error
;@source: novel
;@novel-check: grep "not enumerable" in posts, wiki, examples, advent and fork docs/alpha found no match
;@mutate: r = "Value not enumerable." => r = "5,6,"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
a := Int16[2]()
a[1] := 5, a[2] := 6
r := ""
try for v in a
    r .= v ","
catch TypeError as e
    r := e.Message
Chk(r = "Value not enumerable.")
Print("PASS 047")
