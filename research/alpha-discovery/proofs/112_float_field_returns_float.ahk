;@claim: A Float32 or Float64 field returns a Float even when an Integer was stored.
;@category: struct
;@source: novel
;@novel-check: grep for integer values stored in Float fields in posts/alpha*, wiki, examples/alpha*, advent found no type check on the result
;@mutate: Type(q.f) = "Float" => Type(q.f) = "Integer"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct FF {
    f : Float32
    d : Float64
}
q := FF()
q.f := 3, q.d := 3
Chk(Type(q.f) = "Float" && Type(q.d) = "Float" && String(q.d) = "3.0")
Print("PASS 112")
