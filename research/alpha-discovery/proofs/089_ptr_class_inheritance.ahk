;@claim: Each struct class has an automatic Ptr class, and a derived struct's Ptr class inherits from its base struct's Ptr class.
;@category: struct
;@source: wiki/ahk2-wiki.md
;@mutate: A.Ptr.Prototype.__Class = "A.Ptr" => A.Ptr.Prototype.__Class = "Ptr"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct A {
    x : Int32
}
struct B extends A {
    y : Int32
}
Chk(B.Ptr.Prototype.Base = A.Ptr.Prototype && A.Ptr.Prototype.Base = Struct.Ptr.Prototype && A.Ptr.Prototype.__Class = "A.Ptr")
Print("PASS 089")
