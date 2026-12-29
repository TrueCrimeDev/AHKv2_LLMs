;@claim: PropRef(obj, name) constructs a property reference that works with dereference and ByRef, while IsSetRef rejects a PropRef with TypeError.
;@category: builtin
;@source: novel
;@novel-check: grep "PropRef\(" and "IsSetRef\(" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: o.a = 30 => o.a = 25
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {a: 10}
pr := PropRef(o, "a")
%pr% := 25
Inc(&v) => v += 5
Inc(pr)
err := ""
try IsSetRef(pr)
catch Error as e
    err := Type(e)
Chk(Type(pr) = "PropRef" && o.a = 30 && err = "TypeError")
Print("PASS 348")
