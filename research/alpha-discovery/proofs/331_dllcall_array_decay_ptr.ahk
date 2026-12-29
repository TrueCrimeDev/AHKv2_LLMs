;@claim: DllCall allows a typed array instance to decay to its element type's Ptr parameter type.
;@category: builtin
;@source: fork docs/alpha/v2.1-alpha.34.md
;@mutate: r = -42 => r = 42
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
ia := Int32[2]()
ia[1] := -42
cb := CallbackCreate((p) => p.__Value, , [Int32.Ptr, Int32])
r := DllCall(cb, Int32.Ptr, ia, Int32)
CallbackFree(cb)
Chk(r = -42)
Print("PASS 331")
