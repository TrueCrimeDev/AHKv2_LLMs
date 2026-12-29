;@claim: Props on a class instance lists own value properties and inherited dynamic properties but not methods.
;@category: builtin
;@source: novel
;@novel-check: grep "Props\(\w+\(\)\)" in posts/alpha*, wiki, examples, advent matched only a guard example, none listing a class instance's names
;@mutate: s = "a,P," => s = "a,P,M,"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class K1 {
    a := 1
    P => 2
    M() => 3
}
s := ""
for k in Props(K1())
    s .= k ","
Chk(s = "a,P,")
Print("PASS 153")
