;@claim: An imported function reference inside an untaken branch or an uncalled function does not run the providing module; the module runs when the reference executes.
;@category: module
;@source: novel
;@novel-check: grep "untaken|uncalled|when the reference executes" in fork docs/alpha, qa/tests and examples found no match; test_alpha40.ahk only pins a top-level reference
;@mutate: "A1 A2 B A3 " => "A1 B A2 A3 "
#Requires AutoHotkey v2.1-alpha.40
#Module B
EnvSet("AD", EnvGet("AD") "B ")
GetF() => 1
#Module A
#Import B {GetF}
EnvSet("AD", EnvGet("AD") "A1 ")
Later() => GetF
if EnvGet("AD") = "never"
    f := GetF
EnvSet("AD", EnvGet("AD") "A2 ")
Later()
EnvSet("AD", EnvGet("AD") "A3 ")
#Module __Main
Chk(c) => c ? 0 : ExitApp(14)
Chk(EnvGet("AD") = "A1 A2 B A3 ")
Print("PASS 321")
