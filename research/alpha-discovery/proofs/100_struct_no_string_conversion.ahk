;@claim: A struct instance has no ToString, so String() throws MethodError and concatenation throws TypeError.
;@category: error
;@source: novel
;@novel-check: grep "ToString" in posts/alpha*, wiki, examples/alpha*, advent matched only an ordinary class example
;@mutate: r = "MethodError TypeError " => r = ""
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
a := PT(1), r := ""
try s := String(a)
catch Error as e
    r .= Type(e) " "
try s := "s" a
catch Error as e
    r .= Type(e) " "
Chk(r = "MethodError TypeError ")
Print("PASS 100")
