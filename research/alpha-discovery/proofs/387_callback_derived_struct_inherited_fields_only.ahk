;@claim: CallbackCreate accepts a derived struct class that declares no typed fields of its own (only inherited fields and methods) even before any instance exists.
;@category: builtin
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: r = 42 => r = 0
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct Base2 {
    x : Int32
    y : Int32
}
struct Derived2 extends Base2 {
    Sum() => this.x + this.y
}
cb := CallbackCreate((s) => s.Sum(), , [Derived2, Int32])
r := DllCall(cb, Derived2, Derived2(13, 29), Int32)
CallbackFree(cb)
Chk(r = 42)
Print("PASS 387")
