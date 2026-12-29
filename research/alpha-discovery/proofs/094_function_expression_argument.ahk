;@claim: A block-bodied anonymous function can be passed directly as a call argument.
;@category: syntax
;@source: posts/alpha-tricks.md
;@mutate: = "10,two,30," => = "10,20,30,"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Each(arr, fn) {
    out := ""
    for v in arr
        out .= fn(v) ","
    return out
}
Chk(Each([1, 2, 3], (v) {
    if v = 2
        return "two"
    return v * 10
}) = "10,two,30,")
Print("PASS 094")
