;@claim: Structs that contain themselves directly, through a typed array, or mutually by value parse cleanly while open and throw TypeError "Invalid struct." when closed.
;@category: error
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: ok = 3 => ok = 2
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct Self1 {
    me : Self1
}
struct Self2 {
    arr : Self2[2]
}
struct MutA {
    b : MutB
}
struct MutB {
    a : MutA
}
buf := Buffer(32, 0)
ok := 0
for fn in [() => Self1(), () => Self2.At(buf), () => MutA()] {
    try fn()
    catch TypeError as e
        ok += (e.Message = "Invalid struct.")
}
Chk(ok = 3)
Print("PASS 335")
