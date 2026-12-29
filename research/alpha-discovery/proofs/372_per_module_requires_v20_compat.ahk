;@claim: Placing #Requires AutoHotkey v2.0 inside a #Module gives that module v2.0 compatibility mode (empty-string returns and Float Map keys) while restoring #Requires v2.1 in __Main keeps __Main in v2.1 mode.
;@category: module
;@source: novel
;@novel-check: grep "#Module[^\n]*\r?\n#Requires AutoHotkey v2\.0" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: r3 = "UnsetError" => r3 = "ok"
#Requires AutoHotkey v2.1-alpha.37
#Module Legacy
#Requires AutoHotkey v2.0
EmptyFn() {
}
FloatKey() {
    m := Map()
    m[1.5] := "ok"
    return m[1.5]
}
#Module __Main
#Requires AutoHotkey v2.1-alpha.37
#Import Legacy
Chk(c) => c ? 0 : ExitApp(14)
LocalVoid() {
}
r1 := Legacy.EmptyFn()
r2 := Legacy.FloatKey()
r3 := "ok"
try r3 := LocalVoid()
catch Error as e
    r3 := Type(e)
Chk(Type(r1) = "String" && r1 = "" && r2 = "ok" && r3 = "UnsetError")
Print("PASS 372")
