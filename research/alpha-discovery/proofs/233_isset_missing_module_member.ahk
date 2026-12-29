;@claim: IsSet on a missing module member returns 0, while reading that member throws PropertyError.
;@category: module
;@source: novel
;@novel-check: grep "IsSet\(\w+\.\w+\)" on module objects in posts/alpha*, wiki, examples, advent found none
;@mutate: IsSet(St.Missing) = 0 => IsSet(St.Missing) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module St
global N := 1
#Module __Main
#Import St
r := "read"
try v := St.Missing
catch PropertyError
    r := "PropertyError"
Chk(IsSet(St.Missing) = 0 && IsSet(St.N) = 1 && r = "PropertyError")
Print("PASS 233")
