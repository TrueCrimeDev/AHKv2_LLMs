;@claim: DllCall throws TypeError when passed Any.Prototype for a typed Ptr parameter or a plain object for an IntPtr parameter.
;@category: error
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: e2 = "TypeError" => e2 = "ValueError"
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
e1 := "", e2 := ""
try DllCall("kernel32\GetExitCodeProcess", "Ptr", -1, Int32.Ptr, Any.Prototype)
catch Error as e
    e1 := Type(e)
try DllCall("msvcrt\abs", IntPtr, {}, Int32)
catch Error as e
    e2 := Type(e)
Chk(e1 = "TypeError" && e2 = "TypeError")
Print("PASS 385")
