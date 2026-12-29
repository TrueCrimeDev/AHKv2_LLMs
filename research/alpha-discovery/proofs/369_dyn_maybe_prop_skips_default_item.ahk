;@claim: Dynamic property access obj.%k?% with an unset key short-circuits to no value without invoking __Item.
;@category: unset
;@source: fork docs/alpha/v2.1-alpha.34.md
;@mutate: calls = 0 => calls = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
calls := 0
class Box {
    __Item[k] {
        get {
            global calls += 1
            return "item:" k
        }
    }
}
b := Box()
k := unset
r := b.%k?% ?? "miss"
Chk(r = "miss" && calls = 0)
Print("PASS 369")
