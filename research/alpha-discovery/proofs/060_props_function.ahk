;@claim: The Props function enumerates an object's properties as name and value pairs.
;@category: builtin
;@source: posts/alpha31-modules-export-everything.md
;@mutate: r = "a=1,b=2," => r = "a,b,"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
r := ""
for n, v in Props({a: 1, b: 2})
    r .= n "=" v ","
Chk(r = "a=1,b=2,")
Print("PASS 060")
