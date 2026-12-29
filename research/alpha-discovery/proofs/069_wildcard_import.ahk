;@claim: #Import Module {*} brings the module's functions and variables into scope without the export keyword.
;@category: module
;@source: posts/alpha31-modules-export-everything.md
;@mutate: Area(1) + Pi = 6 => Area(1) + Pi = 7
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module Geo
global Pi := 3
Area(r) => Pi * r * r
#Module __Main
#Import Geo {*}
Chk(Area(1) + Pi = 6)
Print("PASS 069")
