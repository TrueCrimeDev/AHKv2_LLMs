;@claim: Functions defined under #Module AHK are visible in every module without an import.
;@category: module
;@source: posts/alpha31-modules-export-everything.md
;@mutate: Other.Use(5) = 11 => Other.Use(5) = 10
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module AHK
Twice(x) => x * 2
#Module Other
Use(x) => Twice(x) + 1
#Module __Main
#Import Other
Chk(Other.Use(5) = 11 && Twice(4) = 8)
Print("PASS 076")
