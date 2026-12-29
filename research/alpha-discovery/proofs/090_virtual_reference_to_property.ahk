;@claim: The & operator accepts a property access and yields a reference that writes back to the property.
;@category: syntax
;@source: advent/expert/intro.md
;@mutate: o.x = 5 => o.x = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {x: 1}
Add4(&v) => v += 4
Add4(&o.x)
Chk(o.x = 5)
Print("PASS 090")
