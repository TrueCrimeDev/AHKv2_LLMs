;@claim: An instance of a struct with no fields has Size 0 and a Ptr of 0.
;@category: struct
;@source: novel
;@novel-check: grep for fieldless struct instances in posts/alpha*, wiki, examples, advent found only At views, never a constructed instance's Ptr
;@mutate: q.Ptr = 0 => q.Ptr = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct E0 {
}
q := E0()
Chk(q.Size = 0 && q.Ptr = 0)
Print("PASS 133")
