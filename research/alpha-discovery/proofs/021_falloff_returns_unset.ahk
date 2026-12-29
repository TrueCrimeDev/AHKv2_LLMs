;@claim: In v2.1 mode a function that falls off its end returns no value, so assigning the call throws UnsetError.
;@category: changed-behavior
;@source: posts/alpha28-unset-mode.md
;@mutate: r = "unset" => r = "value"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
F() {
}
r := "value"
try v := F()
catch UnsetError
    r := "unset"
Chk(r = "unset")
Print("PASS 021")
