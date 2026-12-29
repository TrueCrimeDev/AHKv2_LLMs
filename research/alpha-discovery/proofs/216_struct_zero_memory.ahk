;@claim: A struct instance can be reset in place by passing it to RtlZeroMemory as a Ptr argument.
;@category: builtin
;@source: novel
;@novel-check: grep "RtlZeroMemory|ZeroMemory" in posts, wiki, examples, advent found no match
;@mutate: q.y = 0 => q.y = 5
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
q := PT(3, 5)
DllCall("RtlZeroMemory", "Ptr", q, "UPtr", q.Size)
Chk(q.x = 0 && q.y = 0)
Print("PASS 216")
