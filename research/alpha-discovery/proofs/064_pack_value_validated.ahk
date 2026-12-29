;@claim: DefineProp rejects a Pack value other than 0, 1, 2, 4 or 8 with ValueError.
;@category: error
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: r = "ValueError" => r = "accepted"
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct S {
    a : Int32
}
r := "accepted"
try DefineProp(S.Prototype, "b", {Type: Int32, Pack: 3})
catch Error as e
    r := Type(e)
Chk(r = "ValueError")
Print("PASS 064")
