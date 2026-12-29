;@claim: DefineProp refuses to add a typed property to an existing plain object and throws "Cannot add typed property."
;@category: error
;@source: novel
;@novel-check: grep "Cannot add typed" in posts, wiki, examples, advent found no match
;@mutate: r = "Cannot add typed property." => r = "added"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {}
r := "added"
try o.DefineProp("n", {Type: Int32})
catch Error as e
    r := e.Message
Chk(r = "Cannot add typed property.")
Print("PASS 232")
