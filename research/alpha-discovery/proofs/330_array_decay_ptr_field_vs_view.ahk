;@claim: Assigning a typed array to a T.Ptr struct field decays it to a pointer while reads from the owner return the array and an unowned At view over the same bytes reads element 1 as T.
;@category: struct
;@source: novel
;@novel-check: docs/alpha/v2.1-alpha.34.md mentions array-to-pointer decay, but no doc, post, example or qa/test checks that owning reads return the array while an unowned At view returns T
;@mutate: view.pp.b = 8 => view.pp.b = 9
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct Pair {
    a : Int32
    b : Int32
}
struct Hold {
    ip : Int32.Ptr
    pp : Pair.Ptr
}
ia := Int32[3](), ia[1] := 101
pa := Pair[2](), pa[1].a := 7, pa[1].b := 8
h := Hold(), h.ip := ia, h.pp := pa
view := Hold.At(h.Ptr)
Chk(Type(h.ip) = "Int32[3]" && h.ip[1] = 101 && Type(view.ip) = "Int32" && view.ip.__Value = 101 && Type(view.pp) = "Pair" && view.pp.b = 8)
Print("PASS 330")
