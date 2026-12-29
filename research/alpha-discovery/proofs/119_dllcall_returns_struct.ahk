;@claim: DllCall returns a struct instance when a struct class is given as the return type.
;@category: builtin
;@source: novel
;@novel-check: grep "msvcrt.div|, DIVT\)" and DllCall calls ending in a struct class in posts/alpha*, wiki, examples, advent found no match
;@mutate: d.rem = 2 => d.rem = 3
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct DIVT {
    quot : Int32
    rem : Int32
}
d := DllCall("msvcrt\div", "Int", 17, "Int", 5, DIVT)
Chk(Type(d) = "DIVT" && d.quot = 3 && d.rem = 2)
Print("PASS 119")
