;@claim: An imported function reference inside an untaken branch or an uncalled function does not run the providing module; the module runs when the reference executes.
;@category: module
;@source: novel
;@novel-check: grep "untaken|uncalled|when the reference executes" in fork docs/alpha and qa/tests found no match; test_alpha40.ahk only pins a top-level reference
;@mutate: "A1 A2 B A3 " => "A1 B A2 A3 "
#Requires AutoHotkey v2.1-alpha.40
#Module B
A_Args.Push("B")
GetF() => 1
#Module A
#Import B {GetF}
A_Args.Push("A1")
Later() => GetF
if A_Args.Length > 5
    f := GetF
A_Args.Push("A2")
Later()
A_Args.Push("A3")
#Module __Main
Chk(c) => c ? 0 : ExitApp(14)
got := ""
for s in A_Args
    got .= s " "
Chk(got = "A1 A2 B A3 ")
Print("PASS 321")
