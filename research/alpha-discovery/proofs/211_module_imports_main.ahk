;@claim: A module can import names from the main script with #Import __Main.
;@category: module
;@source: novel
;@novel-check: grep "#Import __Main" in posts, wiki, examples, advent found no match
;@mutate: Helper.Get() = 42 => Helper.Get() = 41
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module Helper
#Import __Main {Base0}
Get() => Base0 + 1
#Module __Main
#Import Helper
global Base0 := 41
Chk(Helper.Get() = 42)
Print("PASS 211")
