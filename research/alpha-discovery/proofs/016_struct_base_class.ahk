;@claim: Struct instances report their struct name from Type and satisfy "is Struct".
;@category: struct
;@source: examples/alpha28/03_struct_prototype_and_views.ahk
;@mutate: Type(q) = "PT" => Type(q) = "Struct"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
q := PT()
Chk(Type(q) = "PT" && q is Struct && q is PT)
Print("PASS 016")
