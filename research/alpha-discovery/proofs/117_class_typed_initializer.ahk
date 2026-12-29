;@claim: A typed property in an ordinary class can carry an initializer next to untyped instance variables.
;@category: struct
;@source: novel
;@novel-check: grep ": (U?Int\d+|Float\d+) :=" in posts/alpha*, wiki, examples, advent found no match
;@mutate: o.n = 7 => o.n = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class CI {
    n : Int32 := 7
    s := "plain"
}
o := CI()
Chk(o.n = 7 && o.s = "plain" && ObjGetDataSize(o) = 4)
Print("PASS 117")
