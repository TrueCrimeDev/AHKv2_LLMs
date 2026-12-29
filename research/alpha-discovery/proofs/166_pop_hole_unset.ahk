;@claim: Array.Pop on an empty trailing slot returns no value in v2.1 mode.
;@category: changed-behavior
;@source: examples/alpha29/03_builtins_unset.ahk
;@mutate: r = "unset" => r = "value"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
holed := [1], holed.Length := 2
r := "value"
try v := holed.Pop()
catch UnsetError
    r := "unset"
Chk(r = "unset" && holed.Length = 1)
Print("PASS 166")
