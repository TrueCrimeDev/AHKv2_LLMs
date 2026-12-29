;@claim: Using a call that returns no value as an if condition throws UnsetError in v2.1 mode.
;@category: changed-behavior
;@source: posts/alpha28-unset-mode.md
;@mutate: r = "UnsetError" => r = "false"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Nil() {
}
r := ""
try {
    if Nil()
        r := "true"
    else
        r := "false"
}
catch Error as e
    r := Type(e)
Chk(r = "UnsetError")
Print("PASS 139")
