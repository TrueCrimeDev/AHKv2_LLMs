;@claim: DefineProp throws ValueError for a descriptor with an unrecognised key.
;@category: error
;@source: posts/alpha34-unions-enumerable-numput.md
;@mutate: r = "ValueError" => r = "accepted"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {}
r := "accepted"
try o.DefineProp("x", {Vlaue: 1})
catch Error as e
    r := Type(e)
Chk(r = "ValueError")
Print("PASS 059")
