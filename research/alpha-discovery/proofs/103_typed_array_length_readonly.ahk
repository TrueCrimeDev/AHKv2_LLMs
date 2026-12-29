;@claim: A typed array's Length cannot be assigned and throws "Property is read-only."
;@category: error
;@source: novel
;@novel-check: grep "Length :=" in posts/alpha*, wiki, examples/alpha*, advent matched only dwLength field assignments, no typed array case
;@mutate: r = "Property is read-only." => r = "resized"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
a := Int32[3]()
r := "resized"
try a.Length := 5
catch Error as e
    r := e.Message
Chk(r = "Property is read-only." && a.Length = 3)
Print("PASS 103")
