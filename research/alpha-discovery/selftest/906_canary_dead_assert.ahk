;@claim: CANARY. The assertion never executes.
;@category: struct
;@source: novel
;@novel-check: canary
;@mutate: q.a = 1 => q.a = 2
;@expect: reject
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct P {
    a : Int32
}
q := P()
if 0
    Chk(q.a = 1)
Print("PASS 906")
