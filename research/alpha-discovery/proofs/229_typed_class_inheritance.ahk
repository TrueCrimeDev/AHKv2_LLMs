;@claim: A class that extends a class with typed properties appends its own typed properties to the inherited data block.
;@category: struct
;@source: novel
;@novel-check: grep for an ordinary class with typed properties being extended in posts/alpha*, wiki, examples, advent found none
;@mutate: ObjGetDataSize(o) = 8 => ObjGetDataSize(o) = 4
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class A1 {
    x : Int32
    Tag => "a" this.x
}
class B1 extends A1 {
    y : Int32
}
o := B1()
o.x := 3, o.y := 4
Chk(ObjGetDataSize(o) = 8 && o.Tag = "a3" && NumGet(ObjGetDataPtr(o), 4, "Int") = 4)
Print("PASS 229")
