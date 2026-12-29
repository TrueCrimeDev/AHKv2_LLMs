;@claim: Assigning a struct instance to a nested struct field throws an error instead of copying.
;@category: error
;@source: novel
;@novel-check: grep "Assignment to struct" in posts, wiki, examples, advent and fork docs/alpha found no match
;@mutate: r = "Error" => r = "copied"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
struct RC {
    tl : PT
}
box := RC()
r := "copied"
try box.tl := PT(5)
catch Error as e
    r := Type(e)
Chk(r = "Error" && box.tl.x = 0)
Print("PASS 049")
