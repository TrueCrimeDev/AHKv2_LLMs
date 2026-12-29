;@claim: A struct instance works as a Map key and is matched by identity, not by contents.
;@category: struct
;@source: novel
;@novel-check: grep for a struct instance used as a Map key in posts/alpha*, wiki, examples/alpha*, advent found none
;@mutate: m.Has(b) = 0 => m.Has(b) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
a := PT(1), b := PT(1)
m := Map()
m[a] := "k"
Chk(m[a] = "k" && m.Has(b) = 0)
Print("PASS 101")
