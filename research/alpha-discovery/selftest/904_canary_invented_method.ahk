;@claim: CANARY. Arrays have Sort and Join methods.
;@category: builtin
;@source: novel
;@novel-check: canary
;@mutate: "1,2,3" => "3,2,1"
;@expect: reject
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Chk([3, 1, 2].Sort().Join(",") = "1,2,3")
Print("PASS 904")
