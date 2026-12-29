;@claim: Calling an imported function from a module that runs earlier runs the providing module's body first, at the point of the call.
;@category: module
;@source: fork docs/alpha/v2.1-alpha.40.md
;@mutate: "A1 B A2 init " => "B A1 A2 init "
#Requires AutoHotkey v2.1-alpha.40
#Module B
EnvSet("AD", EnvGet("AD") "B ")
state := "init"
GetF() => state
#Module A
#Import B {GetF}
EnvSet("AD", EnvGet("AD") "A1 ")
v := GetF()
EnvSet("AD", EnvGet("AD") "A2 " v " ")
#Module __Main
Chk(c) => c ? 0 : ExitApp(14)
Chk(EnvGet("AD") = "A1 B A2 init ")
Print("PASS 318")
