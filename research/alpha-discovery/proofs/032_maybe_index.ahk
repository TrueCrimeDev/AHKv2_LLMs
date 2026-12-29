;@claim: Indexing a parenthesised maybe-variable yields no value when the variable is unset.
;@category: syntax
;@source: posts/alpha30-void-and-removals.md
;@mutate: First() = "empty" => First() = "full"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
First(list?) => (list?)[1] ?? "empty"
Chk(First() = "empty" && First([9]) = 9)
Print("PASS 032")
