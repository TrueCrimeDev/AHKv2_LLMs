;@claim: A wildcard import skips names that begin with an underscore, which stay reachable through the module object.
;@category: module
;@source: posts/alpha31-modules-export-everything.md
;@mutate: IsSet(_Hid) = 0 => IsSet(_Hid) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module Geo
_Hid() => "hid"
Shown() => "shown"
#Module __Main
#Import Geo {*}
Chk(IsSet(_Hid) = 0 && Shown() = "shown" && Geo._Hid() = "hid")
Print("PASS 070")
