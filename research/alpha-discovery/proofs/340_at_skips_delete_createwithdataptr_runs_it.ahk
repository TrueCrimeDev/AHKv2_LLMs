;@claim: ObjCreateWithDataPtr runs a struct's __Delete on release (including for address 0), whereas StructClass.At skips __Delete.
;@category: struct
;@source: fork docs/alpha/v2.1-alpha.36.md
;@mutate: count = 2 => count = 3
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
count := 0, zeroSeen := 0
struct Tracked {
    x : Int32
    __Delete() {
        global count += 1
        global zeroSeen += (this.Ptr = 0)
    }
}
Make() {
    buf := Buffer(8, 0)
    v1 := Tracked.At(buf)
    v2 := ObjCreateWithDataPtr(Tracked, 0)
    v3 := ObjCreateWithDataPtr(Tracked, buf)
}
Make()
Chk(count = 2 && zeroSeen = 1)
Print("PASS 340")
