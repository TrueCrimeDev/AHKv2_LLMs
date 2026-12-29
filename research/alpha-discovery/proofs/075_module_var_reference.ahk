;@claim: &Module.Var produces a reference to a module variable that ByRef parameters and dereferences can write through.
;@category: module
;@source: posts/alpha33-module-imports-refs.md
;@mutate: St.N = 6 => St.N = 5
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module St
global N := 0
#Module __Main
#Import St
Bump(&v) => v += 5
Bump(&St.N)
r := &St.N
%r% += 1
Chk(St.N = 6)
Print("PASS 075")
