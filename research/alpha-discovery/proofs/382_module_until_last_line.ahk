;@claim: A loop ending with until as the last line of a #Module section loads and executes cleanly.
;@category: module
;@source: fork docs/alpha/v2.1-alpha.32.md
;@mutate: LoopM.c = 3 => LoopM.c = 2
#Requires AutoHotkey v2.1-alpha.37
#Module LoopM
c := 0
loop {
    c++
} until c = 3
#Module __Main
#Import LoopM
Chk(c) => c ? 0 : ExitApp(14)
Chk(LoopM.c = 3)
Print("PASS 382")
