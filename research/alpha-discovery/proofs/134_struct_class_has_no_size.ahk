;@claim: A struct class has no static Size property, so the size must come from an instance or ObjGetDataSize.
;@category: error
;@source: novel
;@novel-check: grep 'no property named "Size"' in posts, wiki, examples, advent found no match
;@mutate: r = "PropertyError" => r = "8"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
r := ""
try r := PT.Size
catch Error as e
    r := Type(e)
Chk(r = "PropertyError" && PT().Size = 8 && ObjGetDataSize(PT()) = 8)
Print("PASS 134")
