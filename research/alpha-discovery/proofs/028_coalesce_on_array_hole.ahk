;@claim: The ?? operator accepts an array item on its left side and supplies the fallback for an empty slot.
;@category: syntax
;@source: examples/alpha28/02_unset_item_error.ahk
;@mutate: = "free" => = "taken"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
a := [1, unset, 3]
Chk((a[2] ?? "free") = "free" && (a[3] ?? "free") = 3)
Print("PASS 028")
