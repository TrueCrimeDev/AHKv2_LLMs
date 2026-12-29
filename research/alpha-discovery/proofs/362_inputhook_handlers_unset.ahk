;@claim: In v2.1 mode unassigned InputHook callback properties such as OnEnd and OnChar return no value instead of an empty string.
;@category: changed-behavior
;@source: fork docs/alpha/v2.1-alpha.29.md
;@mutate: n = 2 => n = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
ih := InputHook()
n := 0
for fn in [() => ih.OnEnd, () => ih.OnChar] {
    try v := fn()
    catch UnsetError
        n++
}
Chk(n = 2)
Print("PASS 362")
