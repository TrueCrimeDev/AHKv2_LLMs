;@claim: Module bodies run in reverse order of definition with __Main last, and an import by itself does not run the imported module early.
;@category: module
;@source: fork examples/alpha21/05_lazy_module_init.ahk
;@mutate: "D C B " => "B C D "
#Requires AutoHotkey v2.1-alpha.39
#Module B
EnvSet("AD", EnvGet("AD") "B ")
Hook() => 1
#Module C
#Import B {Hook}
EnvSet("AD", EnvGet("AD") "C ")
#Module D
EnvSet("AD", EnvGet("AD") "D ")
#Module __Main
Chk(c) => c ? 0 : ExitApp(14)
Chk(EnvGet("AD") = "D C B ")
Print("PASS 320")
