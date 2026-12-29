;@claim: Props on a primitive yields an empty enumerator, and Props(v) snapshots the variable's value so reassigning v mid-loop does not switch the enumerated object.
;@category: builtin
;@source: novel
;@novel-check: grep "Props\(\d+\)" in posts, wiki, examples, docs/alpha and qa/tests found no match; docs/alpha/v2.1-alpha.31.md mentions Props(v) copying v
;@mutate: seen = "k1:1,k2:2," => seen = "z1:9,"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
n := 0
for k in Props(42)
    n++
a := {k1: 1, k2: 2}, b := {z1: 9}
v := a, seen := ""
for k, val in Props(v) {
    v := b
    seen .= k ":" val ","
}
Chk(n = 0 && seen = "k1:1,k2:2,")
Print("PASS 383")
