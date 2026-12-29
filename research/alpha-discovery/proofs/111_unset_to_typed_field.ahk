;@claim: Assigning unset to a typed field throws TypeError instead of clearing it.
;@category: error
;@source: novel
;@novel-check: grep "got an unset" in posts/alpha*, wiki, examples, advent matched only a callback return case
;@mutate: r = "TypeError" => r = "cleared"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
}
p := PT(4)
r := "cleared"
try p.x := unset
catch Error as e
    r := Type(e)
Chk(r = "TypeError" && p.x = 4)
Print("PASS 111")
