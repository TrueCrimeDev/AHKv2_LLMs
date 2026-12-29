; alpha.40: reading an imported function runs the module it comes from
;
; Alpha.39 resolved  handler := Greet  at load time without running the
; module, so calling the reference could read variables that had no value yet.
#Requires AutoHotkey v2.1-alpha.40

#Module Commands
Print("[Commands runs]")
global Prefix := "cmd"
Greet(name) => Prefix ": hello " name
Shout(name) => Prefix ": " StrUpper(name) "!"

#Module App
#Import Commands {Greet, Shout}

; A dispatch table holds references and calls nothing while it is being built.
table := Map("greet", Greet, "shout", Shout)
Print("table built with {} commands", table.Count)

for name in ["greet", "shout"]
    Print(table[name]("ada"))
