;@claim: Hotstring() throws "Invalid option." for an unrecognised option and puts the text from the first bad character in Extra (also in v2.0.32 and later).
;@category: changed-behavior
;@source: fork docs/alpha/v2.1-alpha.40.md
;@mutate: "Invalid option.|foo" => "Invalid option.|P9 foo"
#Requires AutoHotkey v2.1-alpha.40
Chk(c) => c ? 0 : ExitApp(14)
Bad(o) {
    try
        Hotstring(o)
    catch Error as e
        return e.Message "|" e.Extra
    return "-"
}
Chk(Bad("* C Xq") = "Invalid option.|q" && Bad("K50 P9 foo") = "Invalid option.|foo" && Bad("* ? O") = "-")
Print("PASS 326")
