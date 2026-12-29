;@claim: Rebasing a typed class prototype or setting a struct prototype as a class prototype's Base throws ValueError, and a struct prototype lacks GetOwnPropDesc directly.
;@category: error
;@source: novel
;@novel-check: grep "\.Prototype\.Base\s*:=" in posts, wiki, examples, docs/alpha and qa/tests found no match; docs/alpha/v2.1-alpha.24.md calls Prototype.GetOwnPropDesc directly on a class rather than a struct
;@mutate: e3 = "MethodError" => e3 = "PropertyError"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct SBase {
    a : Int32
}
class TSub {
    b : Int32
}
class PlainSub {
}
e1 := "", e2 := "", e3 := ""
try TSub.Prototype.Base := Object.Prototype
catch Error as e
    e1 := Type(e)
try PlainSub.Prototype.Base := SBase.Prototype
catch Error as e
    e2 := Type(e)
try SBase.Prototype.GetOwnPropDesc("a")
catch Error as e
    e3 := Type(e)
Chk(e1 = "ValueError" && e2 = "ValueError" && e3 = "MethodError")
Print("PASS 347")
