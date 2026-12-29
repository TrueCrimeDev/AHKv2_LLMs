;@claim: Indexing a property that yields no value throws UnsetError.
;@category: error
;@source: examples/alpha33/03_struct_guards.ahk
;@mutate: r = "UnsetError" => r = "indexed"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
class Registry {
    table => unset
}
r := "indexed"
try v := Registry().table["key"]
catch Error as e
    r := Type(e)
Chk(r = "UnsetError")
Print("PASS 191")
