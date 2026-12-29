;@claim: A property defined as "=> unset" reads as having no value, which IsSet detects.
;@category: unset
;@source: posts/alpha37-examples.md
;@mutate: IsSet(b1.hook) = 0 => IsSet(b1.hook) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class Btn {
    hook => unset
    name => "ok"
}
b1 := Btn()
Chk(IsSet(b1.hook) = 0 && IsSet(b1.name) = 1)
Print("PASS 036")
