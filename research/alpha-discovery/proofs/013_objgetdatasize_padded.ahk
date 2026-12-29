;@claim: ObjGetDataSize on a struct prototype returns the padded size before any instance exists.
;@category: builtin
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: ObjGetDataSize(S.Prototype) = 8 => ObjGetDataSize(S.Prototype) = 5
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct S {
    a : Int32
    b : Int8
}
Chk(ObjGetDataSize(S.Prototype) = 8)
Print("PASS 013")
