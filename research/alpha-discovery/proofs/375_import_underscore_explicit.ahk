;@claim: Although wildcard imports skip underscore-prefixed module names, an explicit #Import Mod {_name} brings those underscore names into scope.
;@category: module
;@source: fork docs/alpha/v2.1-alpha.31.md
;@mutate: _Helper() = 43 => _Helper() = 42
#Requires AutoHotkey v2.1-alpha.37
#Module Secret
_hidden := 42
_Helper() => _hidden + 1
visible := 10
#Module __Main
#Import Secret {*}
#Import Secret {_hidden, _Helper}
Chk(c) => c ? 0 : ExitApp(14)
Chk(visible = 10 && _hidden = 42 && _Helper() = 43)
Print("PASS 375")
