;@claim: CANARY. StrLen counts characters (true on both versions).
;@category: builtin
;@source: novel
;@novel-check: canary
;@mutate: = 3 => = 4
;@expect: reject
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Chk(StrLen("abc") = 3)
Print("PASS 905")
