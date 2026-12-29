;@claim: A function that has a return expression but falls off its end returns no value in v2.1 mode.
;@category: changed-behavior
;@source: examples/alpha29/02_unset_returns.ahk
;@mutate: r = "unset" => r = "value"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Find(items, want) {
    for i, item in items
        if item = want
            return i
}
r := "value"
try idx := Find([4, 9], 50)
catch UnsetError
    r := "unset"
Chk(r = "unset" && Find([4, 9], 9) = 2)
Print("PASS 174")
