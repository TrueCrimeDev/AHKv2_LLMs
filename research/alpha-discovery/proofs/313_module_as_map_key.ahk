;@claim: A Module object can be used as a Map key.
;@category: module
;@source: novel
;@novel-check: grep for a module object used as a Map key in posts/alpha*, wiki, examples, advent found none
;@mutate: m[St] = "modkey" => m[St] = ""
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module St
global N := 1
#Module Other
global N := 2
#Module __Main
#Import St
#Import Other
m := Map()
m[St] := "modkey"
Chk(m[St] = "modkey" && m.Has(Other) = 0 && m.Count = 1)
Print("PASS 313")
