;@claim: #Import Export re-exports another module's names so importers of the facade can use them.
;@category: module
;@source: posts/alpha31-modules-export-everything.md
;@mutate: G("a") = "hi a" => G("a") = "hi b"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module Core
Greet(n) => "hi " n
#Module Open
#Import Export Core {*}
#Module __Main
#Import Open {Greet as G}
Chk(G("a") = "hi a")
Print("PASS 072")
