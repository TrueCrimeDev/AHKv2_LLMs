;@claim: #Import Export BaseM {*} re-exports all non-underscore names from BaseM through a facade module while keeping underscore names private.
;@category: module
;@source: fork docs/alpha/v2.1-alpha.24.md
;@mutate: F() = 22 => F() = 11
#Requires AutoHotkey v2.1-alpha.37
#Module BaseM
x := 11
_priv := 99
F() => x * 2
#Module FacadeM
#Import Export BaseM {*}
#Module __Main
#Import FacadeM {*}
Chk(c) => c ? 0 : ExitApp(14)
Chk(x = 11 && F() = 22 && !IsSet(_priv))
Print("PASS 377")
