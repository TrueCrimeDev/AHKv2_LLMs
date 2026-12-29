;@claim: A Class(Int32) subclass with custom __Value accessors can be used as a struct field type, transforming reads and writes over its 4-byte storage.
;@category: struct
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: raw = 35 => raw = 350
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
Scaled := Class("Scaled", Int32)
DefineProp(Scaled.Prototype, "__Value", {
    Get: (this) => NumGet(this.Ptr, "Int") * 10,
    Set: (this, val) => NumPut("Int", val // 10, this.Ptr)
})
struct Meter {
    s : Scaled
}
m := Meter()
m.s := 350
raw := NumGet(m.Ptr, "Int")
Chk(m.s = 350 && raw = 35 && m.Size = 4)
Print("PASS 333")
