;@claim: Reading Size from a struct prototype throws TypeError because the property expects an instance.
;@category: error
;@source: novel
;@novel-check: grep "Expected a Struct" in posts, wiki, examples, advent found no match
;@mutate: r = "TypeError" => r = "8"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
r := ""
try r := PT.Prototype.Size
catch Error as e
    r := Type(e)
Chk(r = "TypeError")
Print("PASS 277")
