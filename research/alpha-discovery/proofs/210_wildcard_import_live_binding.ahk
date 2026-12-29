;@claim: A variable imported with a wildcard is a live binding, so a change made inside the module is seen by the importer.
;@category: module
;@source: novel
;@novel-check: grep for a module function mutating a variable that the importer then reads by its imported name in posts/alpha*, wiki, examples, advent found none
;@mutate: N = 9 => N = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module St
global N := 1
Set(v) {
    global N := v
}
#Module __Main
#Import St {*}
first := N
Set(9)
Chk(first = 1 && N = 9)
Print("PASS 210")
