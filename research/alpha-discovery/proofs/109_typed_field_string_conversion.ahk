;@claim: A typed integer field accepts a numeric string and converts it, but throws TypeError for a non-numeric string.
;@category: struct
;@source: novel
;@novel-check: grep "Expected a Number" in posts/alpha*, wiki, examples, advent matched only DllCall and callback cases
;@mutate: r = "TypeError" => r = "stored"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
p := PT()
p.x := "12"
r := "stored"
try p.x := "abc"
catch TypeError
    r := "TypeError"
Chk(p.x = 12 && Type(p.x) = "Integer" && r = "TypeError")
Print("PASS 109")
