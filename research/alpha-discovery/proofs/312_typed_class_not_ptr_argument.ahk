;@claim: An instance of an ordinary class with typed properties cannot be passed as a DllCall Ptr argument and throws PropertyError.
;@category: error
;@source: novel
;@novel-check: grep for a typed class instance passed to DllCall in posts/alpha*, wiki, examples, advent found only struct instances and Buffers
;@mutate: r = "PropertyError" => r = "passed"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class A1 {
    x : Int32
}
o := A1()
r := "passed"
try DllCall("msvcrt\abs", "Ptr", o, "Int")
catch Error as e
    r := Type(e)
Chk(r = "PropertyError" && DllCall("msvcrt\abs", "Ptr", ObjGetDataPtr(o), "Int") >= 0)
Print("PASS 312")
