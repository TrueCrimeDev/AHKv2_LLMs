;@claim: ObjCreateWithDataPtr runs neither __Init nor __New for the instance it creates.
;@category: builtin
;@source: posts/alpha36-data-views.md
;@mutate: Tr.log = "" => Tr.log = "new "
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class Tr {
    static log := ""
    label := "init"
    n : Int32
    __New() => Tr.log .= "new "
}
b := Buffer(4, 0)
t := ObjCreateWithDataPtr(Tr, b.Ptr)
Chk(t.HasOwnProp("label") = 0 && Tr.log = "")
Print("PASS 056")
