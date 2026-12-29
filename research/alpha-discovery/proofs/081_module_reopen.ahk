;@claim: A second #Module section with the same name reopens the module and adds to it.
;@category: module
;@source: fork docs/alpha/v2.1-alpha.20.md
;@mutate: x = "ab" => x = "a"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module M
A() => "a"
#Module __Main
#Import M
x := M.A() M.B()
#Module M
B() => "b"
#Module __Main
Chk(x = "ab")
Print("PASS 081")
