;@claim: A maybe operator on a missing property lets a following member access short-circuit to no value.
;@category: syntax
;@source: novel
;@novel-check: grep "\.\w+\?\.\w+" in posts/alpha*, wiki, examples, advent found no property followed by ?. member access
;@mutate: ?? "none") = "none" => ?? "none") = 2
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {a: {b: 2}}
Chk(((o.q?.b) ?? "none") = "none" && ((o.a?.b) ?? "nob") = 2)
Print("PASS 170")
