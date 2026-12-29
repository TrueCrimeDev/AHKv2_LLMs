;@claim: A typed array instance can be passed to DllCall as a Ptr argument and read back as the filled output buffer.
;@category: builtin
;@source: novel
;@novel-check: grep for a typed array passed as a DllCall output buffer in posts/alpha*, wiki, examples, advent found only Buffer and struct instances
;@mutate: st[2] <= 12 => st[2] > 12
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
st := UInt16[8]()
DllCall("kernel32\GetSystemTime", "Ptr", st, "Void")
Chk(st[1] > 2000 && st[2] >= 1 && st[2] <= 12)
Print("PASS 201")
