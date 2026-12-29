;@claim: In v2.1 mode a bare return yields no value instead of an empty string.
;@category: changed-behavior
;@source: posts/alpha28-unset-mode.md
;@mutate: r = "unset" => r = "value"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
G() {
    return
}
r := "value"
try v := G()
catch UnsetError
    r := "unset"
Chk(r = "unset")
Print("PASS 022")
