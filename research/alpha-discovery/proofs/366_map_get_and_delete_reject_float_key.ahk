;@claim: In v2.1 mode Map.Get and Map.Delete throw TypeError for a Float key instead of UnsetItemError, while the equivalent string key remains valid.
;@category: changed-behavior
;@source: novel
;@novel-check: grep "\.(Get|Delete)\(1\.5" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: e1 = "TypeError" => e1 = "UnsetItemError"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
m := Map("1.5", "str", 1, "int")
e1 := "", e2 := ""
try m.Get(1.5)
catch Error as e
    e1 := Type(e)
try m.Delete(1.5)
catch Error as e
    e2 := Type(e)
Chk(e1 = "TypeError" && e2 = "TypeError" && m["1.5"] = "str")
Print("PASS 366")
