;@claim: In v2.1 mode a built-in with nothing to report, such as FileAppend, returns no value instead of an empty string.
;@category: changed-behavior
;@source: posts/alpha28-unset-mode.md
;@mutate: r = "unset" => r = "value"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
r := "value"
try v := FileAppend("", "*")
catch UnsetError
    r := "unset"
Chk(r = "unset")
Print("PASS 024")
