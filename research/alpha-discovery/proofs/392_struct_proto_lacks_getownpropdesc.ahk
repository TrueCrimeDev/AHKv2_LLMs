;@claim: Calling GetOwnPropDesc directly on a struct prototype throws MethodError (unlike an ordinary typed class), so struct field descriptors must be queried via Object.Prototype.GetOwnPropDesc.Call.
;@category: error
;@source: novel
;@novel-check: posts/alpha24-callbacks-unions.md and docs/alpha/v2.1-alpha.24.md call Prototype.GetOwnPropDesc directly on a class; no doc, post, example or qa/test tests that a struct prototype throws MethodError
;@mutate: d.Type = Int32 => d.Type = Int16
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct S5 {
    a : Int32
}
err := ""
try S5.Prototype.GetOwnPropDesc("a")
catch Error as e
    err := Type(e)
d := Object.Prototype.GetOwnPropDesc.Call(S5.Prototype, "a")
Chk(err = "MethodError" && d.Type = Int32)
Print("PASS 392")
