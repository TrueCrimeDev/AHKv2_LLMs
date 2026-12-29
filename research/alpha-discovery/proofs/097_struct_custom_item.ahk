;@claim: A struct can define __Item so that indexing an instance reads and writes its own memory.
;@category: struct
;@source: novel
;@novel-check: grep "__Item" in posts/alpha*, wiki, examples/alpha*, advent matched only an error message about a method, no struct defining it
;@mutate: v.b = 80 => v.b = 8
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct V3 {
    a : Int32
    b : Int32
    c : Int32
    __Item[i] {
        get => NumGet(this.Ptr, (i - 1) * 4, "Int")
        set => NumPut("Int", value, this.Ptr, (i - 1) * 4)
    }
}
v := V3(7, 8, 9)
v[2] := 80
Chk(v[3] = 9 && v.b = 80)
Print("PASS 097")
