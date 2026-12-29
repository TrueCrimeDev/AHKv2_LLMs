;@claim: Passing a call that returns no value to an optional parameter throws UnsetError instead of leaving the parameter omitted.
;@category: changed-behavior
;@source: novel
;@novel-check: grep for a no-value call passed as an argument in posts/alpha*, wiki, examples, advent found no match
;@mutate: r = "UnsetError" => r = "omitted"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Nil() {
}
G(p?) => IsSet(p) ? "given" : "omitted"
r := ""
try r := G(Nil())
catch Error as e
    r := Type(e)
Chk(r = "UnsetError" && G() = "omitted")
Print("PASS 141")
