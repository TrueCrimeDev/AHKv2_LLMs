;@claim: Comparing two struct instances with = tests identity, so instances with equal contents compare unequal.
;@category: struct
;@source: novel
;@novel-check: grep for struct instances compared with = in posts/alpha*, wiki, examples/alpha*, advent found none
;@mutate: (a = b) = 0 => (a = b) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
a := PT(1, 2), b := PT(1, 2)
Chk((a = b) = 0 && (a = a) = 1)
Print("PASS 099")
