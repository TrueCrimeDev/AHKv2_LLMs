;@claim: A typed array view made with At at an offset pointer acts as a slice that writes into the original array.
;@category: struct
;@source: novel
;@novel-check: grep "\.At\(\w+\.Ptr \+" in posts/alpha*, wiki, examples, advent matched only struct views, no typed array slice
;@mutate: a[3] = 7 => a[3] = 30
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
a := Int32[4]()
loop 4
    a[A_Index] := A_Index * 10
tail := Int32[2].At(a.Ptr + 8)
tail[1] := 7
Chk(tail.Length = 2 && a[3] = 7 && tail[2] = 40)
Print("PASS 217")
