;@claim: Two modules can hold references to each other's functions; the second module's body runs once in the middle of the first and does not re-enter it.
;@category: module
;@source: novel
;@novel-check: grep "import cycle|circular import|each other's functions" in fork docs/alpha, qa/tests and examples found no match
;@mutate: "A1 B A2 b " => "B A1 A2 b "
#Requires AutoHotkey v2.1-alpha.40
#Module B
#Import A {FA}
EnvSet("AD", EnvGet("AD") "B ")
gb := FA
FB() => "b"
#Module A
#Import B {FB}
EnvSet("AD", EnvGet("AD") "A1 ")
ga := FB
EnvSet("AD", EnvGet("AD") "A2 " ga() " ")
FA() => "a"
#Module __Main
Chk(c) => c ? 0 : ExitApp(14)
Chk(EnvGet("AD") = "A1 B A2 b ")
Print("PASS 322")
