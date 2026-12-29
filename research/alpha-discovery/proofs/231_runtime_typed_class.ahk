;@claim: A class created with Class(name, Object) gains a data block when DefineProp adds a typed property to its prototype.
;@category: struct
;@source: novel
;@novel-check: grep 'Class\("' in posts/alpha*, wiki, examples, advent found no run-time class creation call
;@mutate: ObjGetDataSize(k1) = 4 => ObjGetDataSize(k1) = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
K := Class("K", Object)
K.Prototype.DefineProp("n", {Type: Int32})
k1 := K()
k1.n := 5, k1.extra := "own"
Chk(ObjGetDataSize(k1) = 4 && k1.n = 5 && k1.extra = "own" && Type(k1) = "K")
Print("PASS 231")
