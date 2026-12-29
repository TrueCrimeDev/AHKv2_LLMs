;@claim: A standalone ternary, nested or not, can run calls that return no value in any arm; alpha.39 threw UnsetError unless the call that ran was the last one written.
;@category: changed-behavior
;@source: fork docs/alpha/v2.1-alpha.40.md
;@mutate: "ABCA" => "ABCD"
#Requires AutoHotkey v2.1-alpha.40
Chk(c) => c ? 0 : ExitApp(14)
log := ""
FA() {
    global log .= "A"
}
FB() {
    global log .= "B"
}
FC() {
    global log .= "C"
}
for n in [1, 2, 3]
    n = 1 ? FA() : n = 2 ? FB() : FC()
Chk(!IsSet(FA()) && log = "ABCA")
Print("PASS 314")
