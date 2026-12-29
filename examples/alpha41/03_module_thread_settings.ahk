; alpha.41: a sub-module's settings stay in that module's thread
;
; Each module other than __Main and AHK runs in its own thread. Alpha.40 ran
; them in the auto-execute thread, so a library that changed a setting while
; loading changed it for the whole script.
#Requires AutoHotkey v2.1-alpha.41

#Module WindowLibrary
DetectHiddenWindows(true)
SetTitleMatchMode(3)
Print("library: hidden={} match={}", A_DetectHiddenWindows, A_TitleMatchMode)

#Module __Main
#Import WindowLibrary

Print("main:    hidden={} match={}", A_DetectHiddenWindows, A_TitleMatchMode)

; New threads start from the defaults, and the library did not change those.
SetTimer(Check, -20)
Check() {
    Print("timer:   hidden={} match={}", A_DetectHiddenWindows, A_TitleMatchMode)
    ExitApp()
}
