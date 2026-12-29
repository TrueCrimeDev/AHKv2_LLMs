;@claim: #Import inside a function body scopes the imported names to that function.
;@category: module
;@source: posts/alpha33-module-imports-refs.md
;@mutate: FA() FB() = "ab" => FA() FB() = "aa"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module A
global V := "a"
#Module B
global V := "b"
#Module __Main
FA() {
    #Import A {V}
    return V
}
FB() {
    #Import B {V}
    return V
}
Chk(FA() FB() = "ab" && IsSet(V) = 0)
Print("PASS 074")
