; alpha.39: WinGetTransparent returns "" for a window with no transparency
;
; Under a v2.1 #Requires, alpha.38 returned no value at all, so assigning the
; result threw UnsetError. The windows below are created hidden and never shown.
#Requires AutoHotkey v2.1-alpha.39
DetectHiddenWindows(true)

Describe(hwnd) {
    level := WinGetTransparent(hwnd)
    return level = "" ? "not set" : Format("{} of 255 ({}%)", level, Round(level / 255 * 100))
}

win := Gui(, "Transparency test")
Print("new window:   {}", Describe(win.Hwnd))
WinSetTransparent(128, win.Hwnd)
Print("set to 128:   {}", Describe(win.Hwnd))
WinSetTransparent("Off", win.Hwnd)
Print("turned off:   {}", Describe(win.Hwnd))

; Save and restore works for both kinds of window. "" means "put it back to Off".
Dimmed(hwnd, level, action) {
    saved := WinGetTransparent(hwnd)
    WinSetTransparent(level, hwnd)
    try
        action()
    finally
        WinSetTransparent(saved = "" ? "Off" : saved, hwnd)
}
Dimmed(win.Hwnd, 60, () => Print("while dimmed: {}", Describe(win.Hwnd)))
Print("restored:     {}", Describe(win.Hwnd))
win.Destroy()
