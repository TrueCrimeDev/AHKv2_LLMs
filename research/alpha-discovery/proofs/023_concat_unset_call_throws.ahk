;@claim: Concatenating the result of a call that returns no value throws UnsetError in v2.1 mode.
;@category: changed-behavior
;@source: posts/alpha28-unset-mode.md
;@mutate: r = "UnsetError" => r = "none"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
F() {
}
r := "none"
try s := "a" F()
catch Error as e
    r := Type(e)
Chk(r = "UnsetError")
Print("PASS 023")
