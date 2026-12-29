;@claim: Fat-arrow blank-unset propagation does not extend to property getters, so calling a fat-arrow function that reads an unset property throws UnsetError even standalone.
;@category: unset
;@source: fork docs/alpha/v2.1-alpha.29.md
;@mutate: err = "UnsetError" => err = "ok"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {}
o.DefineProp("u", {Get: (*) => unset})
WrapProp(x) => x.u
err := "ok"
try WrapProp(o)
catch Error as e
    err := Type(e)
Chk(err = "UnsetError")
Print("PASS 352")
