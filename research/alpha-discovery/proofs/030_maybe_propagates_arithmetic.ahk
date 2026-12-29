;@claim: A maybe-variable inside an arithmetic expression makes the whole expression yield no value.
;@category: unset
;@source: posts/alpha29-unset-semantics.md
;@mutate: ?? 0) = 0 => ?? 0) = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
set := 4
Chk((((missing?) + 1) ?? 0) = 0 && (((set?) + 1) ?? 0) = 5)
Print("PASS 030")
