;@claim: The unset keyword can be an operand, so Type(unset) is "unset" and unset ?? x yields x.
;@category: syntax
;@source: novel
;@novel-check: grep "Type\(unset\)|\(unset \?\?" in posts, wiki, examples, advent found no match
;@mutate: (unset ?? "lit") = "lit" => (unset ?? "lit") = ""
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Chk(Type(unset) = "unset" && (unset ?? "lit") = "lit" && IsSet(unset) = 0)
Print("PASS 172")
