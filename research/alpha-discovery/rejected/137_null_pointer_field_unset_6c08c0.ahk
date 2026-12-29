;@claim: A pointer-typed struct field that holds null reads as no value.
;@category: unset
;@source: novel
;@novel-check: grep for IsSet on a .Ptr-typed field in posts/alpha*, wiki, examples, advent found no match
;@mutate: IsSet(hh.p) = 0 => IsSet(hh.p) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
struct H {
    p : PT.Ptr
}
hh := H()
before := IsSet(hh.p)
hh.p := PT(6)
Chk(before = 0 && IsSet(hh.p) = 1 && hh.p.x = 6)
Print("PASS 137")
