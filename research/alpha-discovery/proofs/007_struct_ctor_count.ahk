;@claim: A struct constructor throws when the argument count does not match the field count.
;@category: error
;@source: posts/alpha37-examples.md
;@mutate: threw = 2 => threw = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
threw := 0
try PT(1)
catch Error
    threw += 1
try PT(1, 2, 3)
catch Error
    threw += 1
Chk(threw = 2)
Print("PASS 007")
