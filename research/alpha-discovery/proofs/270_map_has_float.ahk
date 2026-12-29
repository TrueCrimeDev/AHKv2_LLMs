;@claim: Map.Has throws TypeError for a Float key instead of returning false.
;@category: changed-behavior
;@source: posts/alpha35-strict-keys-search-path.md
;@mutate: r = "TypeError" => r = "false"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
m := Map(1, "one")
r := "false"
try r := m.Has(1.5) ? "true" : "false"
catch TypeError
    r := "TypeError"
Chk(r = "TypeError")
Print("PASS 270")
