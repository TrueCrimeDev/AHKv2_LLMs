; alpha.39: &Module.Var is a counted reference
;
; Before this fix (upstream #381) the reference was not counted, and the
; process could crash on exit. Alpha.39 includes the fix, so a module variable
; can be passed ByRef like any other variable.
#Requires AutoHotkey v2.1-alpha.39

#Module Settings
global Volume := 140
global Speed := -3
Report() => Format("Volume={} Speed={}", Volume, Speed)

#Module __Main
#Import Settings

Clamp(&value, low, high) {
    value := Min(Max(value, low), high)
}

Print("before: {}", Settings.Report())
Clamp(&Settings.Volume, 0, 100)
Clamp(&Settings.Speed, 1, 10)
Print("after:  {}", Settings.Report())

; The reference can be stored and used after the statement that made it.
ref := &Settings.Volume
%ref% := 55
Print("stored: {}", Settings.Report())
