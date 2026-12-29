;@claim: A derived struct can override a base struct's method and call the original through super.
;@category: struct
;@source: novel
;@novel-check: grep "super\." in posts/alpha*, wiki, examples/alpha*, advent matched only super.__New in a struct constructor
;@mutate: = "der(base1)2" => = "base1"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Base1 {
    v : Int32
    Name() => "base" this.v
}
struct Der1 extends Base1 {
    w : Int32
    Name() => "der(" super.Name() ")" this.w
}
Chk(Der1(1, 2).Name() = "der(base1)2")
Print("PASS 115")
