;@claim: Using a Float as a Map key throws TypeError.
;@category: changed-behavior
;@source: posts/alpha35-strict-keys-search-path.md
;@mutate: r = "TypeError" => r = "ok"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
r := "ok"
m := Map()
try m[4.5] := 1
catch TypeError
    r := "TypeError"
Chk(r = "TypeError" && m.Count = 0)
Print("PASS 040")
