;@claim: IsSet accepts a property access and reports whether the property yields a value.
;@category: builtin
;@source: examples/alpha37/02_isset_properties.ahk
;@mutate: IsSet(cfg.retries) = 0 => IsSet(cfg.retries) = 1
;@expect: accept
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
cfg := {timeout: 5}
Chk(IsSet(cfg.timeout) = 1 && IsSet(cfg.retries) = 0)
Print("PASS 902")
