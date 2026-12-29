;@claim: In v2.1 mode Array.Has, Array.Delete, Array.InsertAt and Array.RemoveAt all reject a Float index with TypeError where v2.0 truncated it to an integer.
;@category: changed-behavior
;@source: novel
;@novel-check: grep "\.(Has|Delete|InsertAt|RemoveAt)\(1\.0" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: n = 4 => n = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
a := [10, 20, 30]
n := 0
for fn in [() => a.Has(1.0), () => a.Delete(1.0), () => a.InsertAt(1.0, 9), () => a.RemoveAt(1.0)] {
    try fn()
    catch TypeError
        n++
}
Chk(n = 4)
Print("PASS 365")
