;@claim: A struct can define __Enum, which makes its instances usable in a for loop.
;@category: struct
;@source: novel
;@novel-check: grep "__Enum" in posts/alpha*, wiki, examples/alpha*, advent found no struct defining it
;@mutate: r = "7,8,9," => r = "7,8,"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct V3 {
    a : Int32
    b : Int32
    c : Int32
    __Enum(n) {
        i := 0
        return (&v) => (++i > 3 ? false : (v := NumGet(this.Ptr, (i - 1) * 4, "Int"), true))
    }
}
r := ""
for e in V3(7, 8, 9)
    r .= e ","
Chk(r = "7,8,9,")
Print("PASS 096")
