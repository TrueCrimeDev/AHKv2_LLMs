;@claim: Names a module imports without Export are not passed on to modules that wildcard-import it.
;@category: module
;@source: posts/alpha31-modules-export-everything.md
;@mutate: IsSet(Greet) = 0 => IsSet(Greet) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module Core
Greet(n) => "hi " n
#Module Fac
#Import Core {*}
Shout(n) => StrUpper(Greet(n))
#Module __Main
#Import Fac {*}
Chk(Shout("b") = "HI B" && IsSet(Greet) = 0)
Print("PASS 073")
