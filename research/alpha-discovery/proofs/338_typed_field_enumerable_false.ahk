;@claim: A typed struct property defined with Enumerable false is omitted by Props while staying part of the struct layout and readable by name.
;@category: struct
;@source: novel
;@novel-check: grep "Type\s*:[^\n]*Enumerable|Enumerable[^\n]*Type\s*:" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: names = "Ptr,pub,Size," => names = "Ptr,priv,pub,Size,"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Sec {
    pub : Int32
}
DefineProp(Sec.Prototype, "priv", {Type: Int32, Enumerable: false})
s := Sec()
s.pub := 1, s.priv := 9
names := ""
for k in Props(s)
    names .= k ","
Chk(names = "Ptr,pub,Size," && s.priv = 9 && s.Size = 8)
Print("PASS 338")
