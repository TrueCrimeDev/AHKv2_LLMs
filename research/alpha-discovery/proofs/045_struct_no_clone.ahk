;@claim: Struct instances have no Clone method, so calling it throws MethodError.
;@category: error
;@source: novel
;@novel-check: grep "\.Clone\(" in posts, wiki, examples, advent matched only GUI and benchmark posts, none about structs
;@mutate: r = "MethodError" => r = "cloned"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
q := PT()
r := "cloned"
try w := q.Clone()
catch Error as e
    r := Type(e)
Chk(r = "MethodError")
Print("PASS 045")
