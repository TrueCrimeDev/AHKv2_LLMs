;@claim: Both Struct.Array.Prototype and individual typed array class prototypes reject new typed properties via DefineProp even before any instance exists.
;@category: error
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: n = 2 => n = 1
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
n := 0
for proto in [Struct.Array.Prototype, Int32[2].Prototype] {
    try DefineProp(proto, "z", {Type: Int32})
    catch Error as e
        n += (e.Message = "Cannot add typed property.")
}
Chk(n = 2)
Print("PASS 342")
