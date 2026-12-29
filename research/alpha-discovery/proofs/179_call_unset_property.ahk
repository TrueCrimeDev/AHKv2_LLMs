;@claim: Calling a property that yields no value throws UnsetError.
;@category: error
;@source: posts/alpha37-examples.md
;@mutate: r = "UnsetError" => r = "called"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class Pipe {
    onStart => unset
}
r := "called"
try Pipe().onStart()
catch Error as e
    r := Type(e)
Chk(r = "UnsetError")
Print("PASS 179")
