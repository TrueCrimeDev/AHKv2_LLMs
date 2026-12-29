;@claim: A nested function without its own #Import bypasses an enclosing function's wildcard #Import and resolves to the global wildcard import unless the outer function also references that name.
;@category: module
;@source: novel
;@novel-check: docs/alpha/v2.1-alpha.39.md notes nested functions without #Import see global wildcards, but no doc, post, example or qa/test documents that mentioning the name in the outer function switches resolution from global to outer via capture
;@mutate: WithRef() = "outer|outer" => WithRef() = "outer|global"
#Requires AutoHotkey v2.1-alpha.39
#Module GlobalM
tag := "global"
#Module OuterM
tag := "outer"
#Module __Main
#Import GlobalM {*}
Chk(c) => c ? 0 : ExitApp(14)
NoRef() {
    #Import OuterM {*}
    Inner() => tag
    return Inner()
}
WithRef() {
    #Import OuterM {*}
    mine := tag
    Inner2() => tag
    return mine "|" Inner2()
}
Chk(NoRef() = "global" && WithRef() = "outer|outer")
Print("PASS 374")
