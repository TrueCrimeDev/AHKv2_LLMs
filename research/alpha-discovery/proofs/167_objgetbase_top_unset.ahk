;@claim: ObjGetBase returns no value at the top of the prototype chain.
;@category: changed-behavior
;@source: examples/alpha29/03_builtins_unset.ahk
;@mutate: r = "unset" => r = "value"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
r := "value"
try b := ObjGetBase(Any.Prototype)
catch UnsetError
    r := "unset"
Chk(r = "unset")
Print("PASS 167")
