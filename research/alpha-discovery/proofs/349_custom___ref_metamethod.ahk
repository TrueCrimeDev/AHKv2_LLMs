;@claim: Defining __Ref(name) on a user class intercepts &obj.prop and can return any custom object with a __Value property for ByRef and dereference.
;@category: syntax
;@source: novel
;@novel-check: grep "__Ref\(" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: cr._v = 120 => cr._v = 12
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class CustomRef {
    _v := 7
    __Ref(name) {
        self := this
        p := {}
        p.DefineProp("__Value", {Get: (*) => self._v, Set: (_, v) => self._v := v * 10})
        return p
    }
}
Inc5(&x) => x += 5
cr := CustomRef()
r := &cr.anything
Inc5(r)
Chk(Type(r) = "Object" && cr._v = 120)
Print("PASS 349")
