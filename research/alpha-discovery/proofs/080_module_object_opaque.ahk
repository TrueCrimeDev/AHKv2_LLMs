;@claim: A Module object is not an Object, Props enumerates nothing from it and HasProp is false, yet dynamic member access by name works.
;@category: module
;@source: novel
;@novel-check: grep "Props\((Stats|Geo|Mod|M|St)\)" and "HasProp\(" in posts, wiki, examples, advent found no match
;@mutate: n = 0 => n = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module St
global N := 1
#Module __Main
#Import St
n := 0
for k, v in Props(St)
    n += 1
Chk(n = 0 && HasProp(St, "N") = 0 && (St is Object) = 0 && St.%"N"% = 1)
Print("PASS 080")
