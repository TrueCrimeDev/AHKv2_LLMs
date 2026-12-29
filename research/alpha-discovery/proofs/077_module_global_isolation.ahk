;@claim: A module's functions do not see the main script's globals, and the main script does not see the module's globals.
;@category: module
;@source: posts/alpha31-modules-export-everything.md
;@mutate: Iso.See() = "blind" => Iso.See() = "sees"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
X := "main"
#Module Iso
See() => IsSet(X) ? "sees" : "blind"
global Y := "isoY"
#Module __Main
#Import Iso
Chk(Iso.See() = "blind" && IsSet(Y) = 0)
Print("PASS 077")
