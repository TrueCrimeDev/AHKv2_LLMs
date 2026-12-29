;@claim: A fat-arrow function that tail-calls a function returning no value also returns no value.
;@category: changed-behavior
;@source: fork docs/alpha/v2.1-alpha.29.md
;@mutate: r = "unset" => r = "value"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
A() {
}
B() => A()
r := "value"
try v := B()
catch UnsetError
    r := "unset"
Chk(r = "unset")
Print("PASS 087")
