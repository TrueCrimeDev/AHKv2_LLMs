;@claim: Class(name, Int32) creates a numeric subclass at run time whose instances keep the 4-byte layout.
;@category: struct
;@source: novel
;@novel-check: grep 'Class\("' in posts/alpha*, wiki, examples, advent found no run-time class creation call
;@mutate: f.Size = 4 => f.Size = 8
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Flag := Class("Flag", Int32)
f := Flag()
f.__Value := 9
Chk(f.Size = 4 && Type(f) = "Flag" && f is Int32 && f.__Value = 9)
Print("PASS 159")
