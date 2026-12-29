;@claim: A property defined with Enumerable false is skipped by the Props method but still listed by OwnProps.
;@category: builtin
;@source: posts/alpha34-unions-enumerable-numput.md
;@mutate: r1 = "id," => r1 = "_h,id,"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {id: 7}
o.DefineProp("_h", {Value: 1, Enumerable: false})
r1 := "", r2 := ""
for n in o.Props()
    r1 .= n ","
for n in o.OwnProps()
    r2 .= n ","
Chk(r1 = "id," && r2 = "_h,id,")
Print("PASS 058")
