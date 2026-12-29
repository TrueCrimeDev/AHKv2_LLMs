;@claim: An instance of an ordinary class with typed properties has no Ptr or Size property, so its address comes from ObjGetDataPtr.
;@category: struct
;@source: novel
;@novel-check: grep "HasProp\(" in posts, wiki, examples, advent found no match
;@mutate: HasProp(o, "Ptr") = 0 => HasProp(o, "Ptr") = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class A1 {
    x : Int32
}
o := A1()
o.x := 21
Chk(HasProp(o, "Ptr") = 0 && HasProp(o, "Size") = 0 && NumGet(ObjGetDataPtr(o), "Int") = 21)
Print("PASS 230")
