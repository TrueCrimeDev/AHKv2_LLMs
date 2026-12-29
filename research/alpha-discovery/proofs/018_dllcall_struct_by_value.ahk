;@claim: DllCall passes a struct by value when the struct class is given as the parameter type.
;@category: builtin
;@source: posts/alpha37-examples.md
;@mutate: hit = 1 => hit = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
struct RC {
    l : Int32
    t : Int32
    r : Int32
    b : Int32
}
box := RC(0, 0, 100, 50)
hit := DllCall("user32\PtInRect", "Ptr", box.Ptr, PT, PT(10, 10), "Int")
miss := DllCall("user32\PtInRect", "Ptr", box.Ptr, PT, PT(10, 60), "Int")
Chk(hit = 1 && miss = 0)
Print("PASS 018")
