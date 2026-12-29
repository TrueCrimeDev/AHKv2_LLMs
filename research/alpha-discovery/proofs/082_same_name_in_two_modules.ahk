;@claim: Two modules can define functions with the same name without a conflict.
;@category: module
;@source: advent/alpha/day4.md
;@mutate: = "from1from2" => = "from1from1"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module M1
Shared() => "from1"
#Module M2
Shared() => "from2"
#Module __Main
#Import M1
#Import M2
Chk(M1.Shared() M2.Shared() = "from1from2")
Print("PASS 082")
