;@claim: When a module's body runs early because of a reference inside a function, A_ThisFunc in the module body is blank rather than the calling function's name.
;@category: module
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: CallerM.val = "" => CallerM.val = "RunIt"
#Requires AutoHotkey v2.1-alpha.38
#Module LazyM
seenFunc := A_ThisFunc
GetVal() => seenFunc
#Module CallerM
#Import LazyM {GetVal}
RunIt() => GetVal()
val := RunIt()
#Module __Main
#Import CallerM
Chk(c) => c ? 0 : ExitApp(14)
Chk(CallerM.val = "")
Print("PASS 378")
