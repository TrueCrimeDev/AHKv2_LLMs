;@claim: Two struct instances can be compared by content with msvcrt memcmp by passing them as Ptr arguments.
;@category: builtin
;@source: novel
;@novel-check: grep "memcmp" in posts, wiki, examples, advent found no match
;@mutate: same = 0 => same = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
a := PT(3, 4), b := PT(3, 4), d := PT(3, 5)
same := DllCall("msvcrt\memcmp", "Ptr", a, "Ptr", b, "UPtr", a.Size, "Int")
diff := DllCall("msvcrt\memcmp", "Ptr", a, "Ptr", d, "UPtr", a.Size, "Int")
Chk(same = 0 && diff != 0)
Print("PASS 214")
