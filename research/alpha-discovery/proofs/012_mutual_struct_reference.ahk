;@claim: Two structs can reference each other regardless of definition order because layouts stay open until first use.
;@category: struct
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: S2().Size = 16 => S2().Size = 12
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct S1 {
    P1 : S2.Ptr
}
struct S2 {
    P2 : S1
    P3 : Int32
}
Chk(S1().Size = A_PtrSize && S2().Size = 16)
Print("PASS 012")
