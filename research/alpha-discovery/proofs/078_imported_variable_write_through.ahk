;@claim: Assigning to a variable imported by name writes to the module's own variable.
;@category: module
;@source: novel
;@novel-check: grep for assignments to imported names (Proxy, Theme, PI, Version, Count) in posts, examples, advent found only definitions inside the owning module
;@mutate: Get() = 50 => Get() = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module St
global N := 1
Get() => N
#Module __Main
#Import St {N, Get}
N := 50
Chk(Get() = 50)
Print("PASS 078")
