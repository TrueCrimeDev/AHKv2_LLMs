;@claim: StructClass.At accepts an address below 65536 and returns a view without dereferencing it.
;@category: struct
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: v.Ptr = 100 => v.Ptr = 101
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
v := PT.At(100)
Chk(v.Ptr = 100)
Print("PASS 011")
