; alpha.40: an unknown hotstring option is an error
;
; Alpha.39 ignored it, so a typo gave a hotstring that behaved differently
; from what was written. In a  :opts:abc::  line the error is at load time.
#Requires AutoHotkey v2.1-alpha.40

; Check option strings from a settings file before using them. Each hotstring
; is created switched off, so nothing on the desktop is affected.
CheckOptions(opts) {
    try {
        Hotstring(":" opts ":zqx" A_TickCount, "text", "Off")
        return "ok"
    } catch Error as e
        return e.Message
}

for opts in ["*", "*?", "C1", "SI", "K-1", "Q", "*W"]
    Print("{:-4} {}", opts, CheckOptions(opts))

; The options-only form is checked too. NoMouse belongs to #Hotstring only.
for opts in ["*0 C1", "NoMouse"] {
    try {
        Hotstring(opts)
        Print("Hotstring('{}') ok", opts)
    } catch Error as e
        Print("Hotstring('{}') {}", opts, e.Message)
}
ExitApp()
