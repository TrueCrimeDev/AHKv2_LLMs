;@claim: Storing a no-value call result in a Map item throws UnsetError and leaves the existing value in place.
;@category: changed-behavior
;@source: novel
;@novel-check: grep for a no-value call assigned to an item in posts/alpha*, wiki, examples, advent found only literal unset assignments
;@mutate: m["k"] = 1 => m["k"] = ""
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Nil() {
}
m := Map("k", 1)
r := "stored"
try m["k"] := Nil()
catch UnsetError
    r := "UnsetError"
Chk(r = "UnsetError" && m["k"] = 1)
Print("PASS 142")
