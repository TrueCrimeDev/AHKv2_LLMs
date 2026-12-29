;@claim: A function's own wildcard import takes precedence over a global wildcard import of the same name.
;@category: module
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: F() = "local" => F() = "global"
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
#Module G
global W := "global"
#Module L
global W := "local"
#Module __Main
#Import G {*}
F() {
    #Import L {*}
    return W
}
Chk(F() = "local" && W = "global")
Print("PASS 083")
