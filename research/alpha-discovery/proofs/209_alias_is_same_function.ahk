;@claim: A name imported under an alias is the same function object as the module member.
;@category: module
;@source: novel
;@novel-check: grep for identity comparison between an imported alias and a module member in posts/alpha*, wiki, examples, advent found none
;@mutate: (A2 = Geo.Area) = 1 => (A2 = Geo.Area) = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module Geo
Area(r) => 3 * r * r
#Module __Main
#Import Geo
#Import Geo {Area as A2}
Chk((A2 = Geo.Area) = 1 && A2.Name = "Area")
Print("PASS 209")
