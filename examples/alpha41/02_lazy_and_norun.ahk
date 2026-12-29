; alpha.41: #Import options *Lazy and *NoRun
;
; A plain #Import runs the module first. *Lazy waits for the first use of an
; imported name. *NoRun never runs the module because of the import.
; Alpha.40 rejects both options with "Invalid import".
#Requires AutoHotkey v2.1-alpha.41

#Module Dictionary
Print("  [Dictionary loads]")
global Words := Map("hello", "bonjour", "cat", "chat")
Translate(word) => Words.Get(word, word)

#Module Plugin
Print("  [Plugin runs in its own turn]")
global Ready := true

#Module __Main
#Import Dictionary *Lazy {Translate}
#Import Plugin *NoRun {Ready}

Print("main starts")

; Dictionary has not run yet. The first use of Translate runs it.
Print("cat -> {}", Translate("cat"))
Print("hello -> {}", Translate("hello"))

; Reading Ready does not run Plugin, so the variable has no value here.
Print("Plugin ready: {}", IsSet(Ready) ? "yes" : "not yet")
Print("main ends")
