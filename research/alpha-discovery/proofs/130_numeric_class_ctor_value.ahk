;@claim: A numeric class constructor accepts an initial value.
;@category: struct
;@source: novel
;@novel-check: grep "Int32\([0-9]" in posts, wiki, examples, advent found no match
;@mutate: Int32(5).__Value = 5 => Int32(5).__Value = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Chk(Int32(5).__Value = 5 && Float64(1.5).__Value = 1.5 && Int32().__Value = 0)
Print("PASS 130")
