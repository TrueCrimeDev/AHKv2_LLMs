;@claim: #Import Module {Name as Alias} binds an imported name under a different local name.
;@category: module
;@source: posts/alpha31-modules-export-everything.md
;@mutate: A2(2) = 12 => A2(2) = 4
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module Geo
Area(r) => 3 * r * r
#Module __Main
#Import Geo {Area as A2}
Chk(A2(2) = 12 && IsSet(Area) = 0)
Print("PASS 071")
