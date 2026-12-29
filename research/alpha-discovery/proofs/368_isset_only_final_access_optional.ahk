;@claim: IsSet(o.x.y) makes only the final member optional so a missing intermediate throws PropertyError, and IsSet(arr[i]) still throws IndexError for out-of-bounds or zero indexes.
;@category: error
;@source: fork docs/alpha/v2.1-alpha.37.md
;@mutate: e2 = "IndexError" => e2 = "PropertyError"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {a: {b: 1}}
arr := [10, , 30]
e1 := "", e2 := "", e3 := ""
try IsSet(o.x.y)
catch Error as e
    e1 := Type(e)
try IsSet(arr[99])
catch Error as e
    e2 := Type(e)
try IsSet(arr[0])
catch Error as e
    e3 := Type(e)
Chk(e1 = "PropertyError" && e2 = "IndexError" && e3 = "IndexError" && IsSet(arr[2]) = 0)
Print("PASS 368")
