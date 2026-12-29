;@claim: ObjSetCapacity on a struct instance throws TypeError and leaves the struct intact.
;@category: error
;@source: examples/alpha33/03_struct_guards.ahk
;@mutate: r = "TypeError" => r = "resized"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Pixel {
    r : UInt8
    g : UInt8
}
px := Pixel(255, 1)
r := "resized"
try ObjSetCapacity(px, 8)
catch Error as e
    r := Type(e)
Chk(r = "TypeError" && px.r = 255 && px.Size = 2)
Print("PASS 190")
