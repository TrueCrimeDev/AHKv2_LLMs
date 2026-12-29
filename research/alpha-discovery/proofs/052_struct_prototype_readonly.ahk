;@claim: Replacing a struct class's Prototype throws "Property is read-only."
;@category: error
;@source: posts/alpha28-unset-mode.md
;@mutate: r = "Property is read-only." => r = "replaced"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
r := "replaced"
try PT.Prototype := Object()
catch Error as e
    r := e.Message
Chk(r = "Property is read-only.")
Print("PASS 052")
