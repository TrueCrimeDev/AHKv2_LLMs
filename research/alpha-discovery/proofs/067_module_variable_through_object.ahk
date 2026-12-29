;@claim: A module's global variable can be read and assigned through the module object, and module functions see the new value.
;@category: module
;@source: examples/alpha33/02_module_ref.ahk
;@mutate: St.Get() = 77 => St.Get() = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module St
global N := 1
Get() => N
#Module __Main
#Import St
before := St.N
St.N := 77
Chk(before = 1 && St.Get() = 77)
Print("PASS 067")
