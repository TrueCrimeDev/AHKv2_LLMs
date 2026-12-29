;@claim: A block-bodied anonymous function can be called immediately where it is defined.
;@category: syntax
;@source: novel
;@novel-check: grep "\}\)\(" in posts/alpha*, wiki, examples, advent found no immediately invoked block function
;@mutate: v = 8 => v = 4
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
v := ((x) {
    doubled := x * 2
    return doubled
})(4)
Chk(v = 8)
Print("PASS 262")
