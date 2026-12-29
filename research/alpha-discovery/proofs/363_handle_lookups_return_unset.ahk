;@claim: In v2.1 mode GuiFromHwnd, GuiCtrlFromHwnd and MenuFromHandle return no value instead of an empty string when given an unowned handle such as 0.
;@category: changed-behavior
;@source: fork docs/alpha/v2.1-alpha.29.md
;@mutate: n = 3 => n = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
n := 0
for fn in [() => GuiFromHwnd(0), () => GuiCtrlFromHwnd(0), () => MenuFromHandle(0)] {
    try v := fn()
    catch UnsetError
        n++
}
Chk(n = 3)
Print("PASS 363")
