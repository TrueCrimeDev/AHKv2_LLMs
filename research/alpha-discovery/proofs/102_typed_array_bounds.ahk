;@claim: A typed array throws IndexError for index 0 and for indexes beyond its length in either direction.
;@category: error
;@source: novel
;@novel-check: grep "IndexError" near typed arrays in posts/alpha*, wiki, examples/alpha*, advent found only ordinary Array cases
;@mutate: n = 3 => n = 2
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
a := Int32[3]()
n := 0
for i in [4, 0, -4] {
    try v := a[i]
    catch IndexError
        n += 1
}
Chk(n = 3 && a[-3] = 0)
Print("PASS 102")
