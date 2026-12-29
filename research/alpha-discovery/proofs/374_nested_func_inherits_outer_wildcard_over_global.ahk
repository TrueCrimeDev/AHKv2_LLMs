;@claim: A nested function with no #Import of its own inherits its enclosing function's wildcard #Import over the module's global wildcard import, while module-level code still reads the global import.
;@category: module
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: WithOuter() = "outer" => WithOuter() = "global"
#Requires AutoHotkey v2.1-alpha.39
#Module GlobalM
tag := "global"
#Module OuterM
tag := "outer"
#Module __Main
#Import GlobalM {*}
Chk(c) => c ? 0 : ExitApp(14)
WithOuter() {
    #Import OuterM {*}
    Inner() => tag
    return Inner()
}
Chk(WithOuter() = "outer" && tag = "global")
Print("PASS 374")
