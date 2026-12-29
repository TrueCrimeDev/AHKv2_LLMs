;@claim: A struct can be declared nested inside an ordinary class, producing an Outer.Inner Struct subclass.
;@category: struct
;@source: fork examples/alpha37/01_struct_constructors.ahk
;@mutate: Type(x) = "Outer.Inner" => Type(x) = "Inner"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class Outer {
    struct Inner {
        v : Int32
    }
}
x := Outer.Inner(77)
Chk(Type(x) = "Outer.Inner" && x.v = 77 && (x is Struct))
Print("PASS 391")
