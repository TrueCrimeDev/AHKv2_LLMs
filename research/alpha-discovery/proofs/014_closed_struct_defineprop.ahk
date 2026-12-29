;@claim: Adding a typed property to a struct after an instance exists throws "Cannot add typed property."
;@category: error
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: r = "Cannot add typed property." => r = "none"
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct S {
    a : Int32
}
q := S()
r := "none"
try DefineProp(S.Prototype, "b", {Type: Int32})
catch Error as e
    r := e.Message
Chk(r = "Cannot add typed property.")
Print("PASS 014")
