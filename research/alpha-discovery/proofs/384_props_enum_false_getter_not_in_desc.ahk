;@claim: A dynamic getter defined with Enumerable false is omitted by Props while still callable by name, and GetOwnPropDesc omits the Enumerable key from its returned descriptor.
;@category: builtin
;@source: novel
;@novel-check: grep "dHid\.Enumerable|Enumerable.*GetOwnPropDesc" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: names = "pub," => names = "hid,pub,"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {}
o.DefineProp("pub", {Get: (*) => 1})
o.DefineProp("hid", {Get: (*) => 2, Enumerable: false})
dHid := o.GetOwnPropDesc("hid")
names := ""
for k in Props(o)
    names .= k ","
Chk(names = "pub," && o.hid = 2 && !dHid.HasOwnProp("Enumerable"))
Print("PASS 384")
