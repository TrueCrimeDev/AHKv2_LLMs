;@claim: Props on a struct instance enumerates Ptr and Size before the typed fields.
;@category: builtin
;@source: novel
;@novel-check: grep "Props\(" in posts, wiki, examples, advent matched only Props on a String, never on a struct
;@mutate: r = "Ptr,Size,x,y," => r = "x,y,"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
r := ""
for n, v in Props(PT(3, 4))
    r .= n ","
Chk(r = "Ptr,Size,x,y,")
Print("PASS 046")
