;@claim: While a typed class is still open its prototype's Base is writable, once instantiated assigning Base throws "Property is read-only.", and assigning a Struct prototype as Base throws "Invalid base.".
;@category: struct
;@source: novel
;@novel-check: grep "\.Prototype\.Base\s*:=" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: instOpen.k = 1 => instOpen.k = 2
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
class PlainBase {
    k := 1
}
class TSubOpen {
    b : Int32
}
class TSubClosed {
    b : Int32
}
struct SBase {
    a : Int32
}
class PlainSub {
}
TSubOpen.Prototype.Base := PlainBase.Prototype
instOpen := TSubOpen()
instOpen.b := 9
instClosed := TSubClosed()
eClosed := "", eStruct := ""
try TSubClosed.Prototype.Base := PlainBase.Prototype
catch ValueError as e
    eClosed := e.Message
try PlainSub.Prototype.Base := SBase.Prototype
catch ValueError as e
    eStruct := e.Message
Chk(instOpen.k = 1 && instOpen.b = 9 && eClosed = "Property is read-only." && eStruct = "Invalid base.")
Print("PASS 347")
