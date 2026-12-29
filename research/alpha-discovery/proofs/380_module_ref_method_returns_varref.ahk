;@claim: Calling Module.__Ref(name) directly returns a VarRef (which IsSetRef accepts), unlike Object.__Ref which returns a PropRef.
;@category: module
;@source: novel
;@novel-check: grep "\.__Ref\(" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: StoreM.x = 55 => StoreM.x = 10
#Requires AutoHotkey v2.1-alpha.37
#Module StoreM
x := 10
#Module __Main
#Import StoreM
Chk(c) => c ? 0 : ExitApp(14)
r := StoreM.__Ref("x")
ok := (Type(r) = "VarRef" && IsSetRef(r) = 1)
%r% := 55
Chk(ok && StoreM.x = 55)
Print("PASS 380")
