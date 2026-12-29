;@claim: Taking &obj[] produces a PropRef bound to __Item, so dereference and ByRef read and write through a parameterless __Item property.
;@category: syntax
;@source: novel
;@novel-check: grep "&\w+\[\]" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: z[] = 42 => z[] = 5
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class ZeroIdx {
    _val := 5
    __Item {
        get => this._val
        set => this._val := value
    }
}
z := ZeroIdx()
rz := &z[]
%rz% := 42
Chk(Type(rz) = "PropRef" && z[] = 42)
Print("PASS 350")
