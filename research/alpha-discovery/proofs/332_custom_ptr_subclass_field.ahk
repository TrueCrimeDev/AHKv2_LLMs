;@claim: A Class(StructClass.Ptr) subclass with its own __Value getter can be used as a struct field type and runs that getter on read.
;@category: struct
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: w.p = 42 => w.p = 14
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct Box {
    v : Int32
}
BPtr := Class("BPtr", Box.Ptr)
DefineProp(BPtr.Prototype, "__Value", {Get: (this) => Box.At(NumGet(this.Ptr, "Ptr")).v * 3})
struct Wrap {
    p : BPtr
}
b := Box(14)
w := Wrap()
w.p := b
Chk(w.p = 42)
Print("PASS 332")
