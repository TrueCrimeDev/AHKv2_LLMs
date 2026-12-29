;@claim: Indexing an Array with the Float 1.0 throws TypeError.
;@category: changed-behavior
;@source: posts/alpha35-strict-keys-search-path.md
;@mutate: r = "TypeError" => r = "ok"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
r := "ok"
try v := [1, 2][1.0]
catch TypeError
    r := "TypeError"
Chk(r = "TypeError")
Print("PASS 042")
