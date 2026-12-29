;@claim: A trailing maybe operator on a missing property yields no value instead of throwing PropertyError.
;@category: syntax
;@source: posts/alpha33-module-imports-refs.md
;@mutate: (o.q? ?? "dflt") = "dflt" => (o.q? ?? "dflt") = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
o := {a: 1}
Chk((o.q? ?? "dflt") = "dflt" && IsSet(o.q?) = 0 && (o.a? ?? "dflt") = 1)
Print("PASS 151")
