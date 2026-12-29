;@claim: A typed array view made with At over StrPtr reads a string's UTF-16 code units in place.
;@category: struct
;@source: novel
;@novel-check: grep "StrPtr" in posts, wiki, examples, advent found no match
;@mutate: v[3] = 75 => v[3] = 72
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
s := "AHK"
v := UInt16[3].At(StrPtr(s))
Chk(v[1] = 65 && Chr(v[2]) = "H" && v[3] = 75)
Print("PASS 128")
