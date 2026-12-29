;@claim: A dynamic property access with a maybe-variable name yields no value when the name is unset.
;@category: syntax
;@source: examples/alpha34/01_enumerable_props.ahk
;@mutate: Field({t: 5}) = "nofield" => Field({t: 5}) = 5
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Field(obj, name?) => obj.%name?% ?? "nofield"
Chk(Field({t: 5}, "t") = 5 && Field({t: 5}) = "nofield")
Print("PASS 037")
