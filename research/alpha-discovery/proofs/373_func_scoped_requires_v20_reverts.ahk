;@claim: Placing #Requires AutoHotkey v2.0 inside a function puts nested functions declared after it in v2.0 mode (allowing Float Map keys and empty returns) and automatically reverts to v2.1 mode when the enclosing function ends.
;@category: changed-behavior
;@source: fork docs/alpha/v2.1-alpha.34.md
;@mutate: outerErr = "TypeError" => outerErr = "ok"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
RunCompat() {
    #Requires AutoHotkey v2.0
    MakeFloatMap() {
        m := Map()
        m[1.5] := "v20"
        return m[1.5]
    }
    return MakeFloatMap()
}
outerErr := "ok"
try {
    m2 := Map()
    m2[1.5] := "v21"
} catch Error as e {
    outerErr := Type(e)
}
Chk(RunCompat() = "v20" && outerErr = "TypeError")
Print("PASS 373")
