;@claim: Directly assigning an imported module variable (copied := x) in a module that runs earlier triggers the providing module's body before reading x.
;@category: module
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: DstM.copied = 123 => DstM.copied = 0
#Requires AutoHotkey v2.1-alpha.38
#Module SrcM
x := 123
#Module DstM
#Import SrcM {x}
copied := x
#Module __Main
#Import DstM
Chk(c) => c ? 0 : ExitApp(14)
Chk(DstM.copied = 123)
Print("PASS 381")
