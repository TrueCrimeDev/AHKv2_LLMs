;@claim: The ??= operator works on properties and Map items, assigning only when the target has no value.
;@category: syntax
;@source: advent/alpha/day3.md
;@mutate: m["k"] = "first" => m["k"] = "second"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {}
o.n ??= 4
o.n ??= 9
m := Map()
m["k"] ??= "first"
m["k"] ??= "second"
Chk(o.n = 4 && m["k"] = "first")
Print("PASS 038")
