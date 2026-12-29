;@claim: Class(name, Struct) creates a struct class at run time, and DefineProp adds typed fields to it.
;@category: struct
;@source: advent/alpha/day5.md
;@mutate: x.Size = 16 => x.Size = 10
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
T := Class("Dyn", Struct)
DefineProp(T.Prototype, "a", {Type: Int16})
DefineProp(T.Prototype, "b", {Type: Int64})
x := T()
x.b := 5
Chk(x.Size = 16 && Type(x) = "Dyn" && x is Struct && NumGet(x.Ptr, 8, "Int64") = 5)
Print("PASS 062")
