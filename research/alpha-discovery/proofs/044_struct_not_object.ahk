;@claim: A struct instance is not an Object and has no DefineProp method.
;@category: struct
;@source: novel
;@novel-check: grep "is Object" and "no method named .DefineProp" in posts, wiki, examples, advent found no match
;@mutate: (q is Object) = 0 => (q is Object) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
q := PT()
Chk((q is Object) = 0 && HasMethod(q, "DefineProp") = 0 && (PT.Prototype is Object) = 0)
Print("PASS 044")
