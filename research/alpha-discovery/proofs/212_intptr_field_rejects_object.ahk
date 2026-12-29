;@claim: An IntPtr field does not accept a Buffer object in place of an address and throws TypeError.
;@category: error
;@source: novel
;@novel-check: grep "got a Buffer" in posts, wiki, examples, advent found no match
;@mutate: r = "TypeError" => r = "stored"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct HH {
    h : IntPtr
}
q := HH(), b := Buffer(4)
r := "stored"
try q.h := b
catch Error as e
    r := Type(e)
q.h := b.Ptr
Chk(r = "TypeError" && q.h = b.Ptr)
Print("PASS 212")
