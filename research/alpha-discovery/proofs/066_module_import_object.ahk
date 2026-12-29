;@claim: #Module defines a named module in the same file, and #Import binds it as a Module object whose functions are called through it.
;@category: module
;@source: posts/alpha31-modules-export-everything.md
;@mutate: Geo.Area(2) = 12 => Geo.Area(2) = 13
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module Geo
global Pi := 3
Area(r) => Pi * r * r
#Module __Main
#Import Geo
Chk(Geo.Area(2) = 12 && Type(Geo) = "Module" && IsSet(Area) = 0)
Print("PASS 066")
