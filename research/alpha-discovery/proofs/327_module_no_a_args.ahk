;@claim: A_Args is a global of __Main and not a built-in variable, so code in another module cannot see it.
;@category: module
;@source: novel
;@novel-check: grep "A_Args" in fork docs/alpha and qa/tests found no statement about module visibility
;@mutate: seen = 0 => seen = 1
#Requires AutoHotkey v2.1-alpha.39
#Module M
Sees() => IsSet(A_Args)
#Module __Main
#Import M
Chk(c) => c ? 0 : ExitApp(14)
seen := M.Sees()
Chk(seen = 0 && IsSet(A_Args) && A_Args is Array)
Print("PASS 327")
