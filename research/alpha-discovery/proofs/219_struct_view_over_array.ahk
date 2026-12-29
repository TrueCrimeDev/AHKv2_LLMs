;@claim: A struct view can be laid over a typed array's memory so its fields alias the array elements.
;@category: struct
;@source: novel
;@novel-check: grep for StructClass.At over a typed array pointer in posts/alpha*, wiki, examples, advent found none
;@mutate: a[2] = 99 => a[2] = 20
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
a := Int32[2]()
a[1] := 10, a[2] := 20
v := PT.At(a.Ptr)
v.y := 99
Chk(v.x = 10 && a[2] = 99)
Print("PASS 219")
