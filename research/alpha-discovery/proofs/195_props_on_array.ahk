;@claim: Props on an Array lists Capacity and Length and does not list the elements.
;@category: builtin
;@source: novel
;@novel-check: grep "Capacity" in posts/alpha*, wiki, examples/alpha*, advent matched only ObjSetCapacity guard text, no Props listing
;@mutate: s = "Capacity,Length," => s = "1,2,"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
s := ""
for k, v in Props([5, 6])
    s .= k ","
Chk(s = "Capacity,Length,")
Print("PASS 195")
