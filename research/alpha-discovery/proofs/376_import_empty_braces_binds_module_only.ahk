;@claim: #Import Mod {} binds only the Module object into scope without importing any of the module's members.
;@category: module
;@source: fork docs/alpha/v2.1-alpha.20.md
;@mutate: ModA.val = 77 => ModA.val = 0
#Requires AutoHotkey v2.1-alpha.37
#Module ModA
val := 77
#Module __Main
#Import ModA {}
Chk(c) => c ? 0 : ExitApp(14)
Chk(Type(ModA) = "Module" && ModA.val = 77 && !IsSet(val))
Print("PASS 376")
