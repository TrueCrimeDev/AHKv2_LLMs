;@claim: A fieldless struct with computed properties can wrap a window handle through At.
;@category: struct
;@source: posts/alpha28-unset-mode.md
;@mutate: w.Cls = "AutoHotkey" => w.Cls = ""
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Wnd {
    Cls => WinGetClass("ahk_id " this.Ptr)
}
DetectHiddenWindows(true)
w := Wnd.At(A_ScriptHwnd)
Chk(w.Size = 0 && w.Ptr = A_ScriptHwnd && w.Cls = "AutoHotkey" && w is Wnd)
Print("PASS 193")
