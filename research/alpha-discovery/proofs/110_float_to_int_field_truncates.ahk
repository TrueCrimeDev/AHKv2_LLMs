;@claim: Assigning a Float to a typed integer field truncates toward zero.
;@category: struct
;@source: novel
;@novel-check: grep "truncat" in posts/alpha*, wiki, examples/alpha*, advent found no match
;@mutate: p.y = -3 => p.y = -4
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
p := PT()
p.x := 3.9, p.y := -3.9
Chk(p.x = 3 && p.y = -3)
Print("PASS 110")
