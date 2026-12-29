;@claim: The ?. operator combines with a dynamic property name and yields no value when the object is unset.
;@category: syntax
;@source: examples/alpha30/02_maybe_call_index.ahk
;@mutate: Get("a") = "default" => Get("a") = "d2"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Get(key, cfg?) => (cfg?.%key%) ?? "default"
Chk(Get("a") = "default" && Get("a", {a: 1}) = 1)
Print("PASS 033")
