;@claim: Reading an imported function as a value, without calling it, runs the providing module's body at that point.
;@category: module
;@source: fork docs/alpha/v2.1-alpha.40.md
;@mutate: "A1 B A2 init " => "A1 A2 B init "
#Requires AutoHotkey v2.1-alpha.40
#Module B
EnvSet("AD", EnvGet("AD") "B ")
state := "init"
GetF() => state
#Module A
#Import B {GetF}
EnvSet("AD", EnvGet("AD") "A1 ")
f := GetF
EnvSet("AD", EnvGet("AD") "A2 " f() " ")
#Module __Main
Chk(c) => c ? 0 : ExitApp(14)
Chk(EnvGet("AD") = "A1 B A2 init ")
Print("PASS 319")
