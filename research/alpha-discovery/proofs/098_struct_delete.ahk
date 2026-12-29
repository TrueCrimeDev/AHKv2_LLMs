;@claim: A struct's __Delete runs when its last reference is released.
;@category: struct
;@source: examples/alpha27/02_struct_lifecycle.ahk
;@mutate: log = "del5 del6 " => log = "del6 del5 "
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct R {
    h : Int32
    __Delete() {
        global log .= "del" this.h " "
    }
}
log := ""
F() {
    q := R(5)
}
F()
w := R(6)
w := 0
Chk(log = "del5 del6 ")
Print("PASS 098")
