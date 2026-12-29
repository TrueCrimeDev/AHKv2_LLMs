;@claim: ObjCreateWithDataPtr throws PropertyError when given an object that has no Ptr property.
;@category: error
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: r = "PropertyError" => r = "made"
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
class Vw {
    n : Int32
}
r := "made"
try v := ObjCreateWithDataPtr(Vw, {})
catch Error as e
    r := Type(e)
Chk(r = "PropertyError")
Print("PASS 251")
