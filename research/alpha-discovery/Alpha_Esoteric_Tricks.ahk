#Requires AutoHotkey v2.1-alpha.38
; Esoteric syntax tricks for AutoHotkey v2.1-alpha. Every section checks its own result.
; Run:  AutoHotkey64Console.exe /Headless Alpha_Esoteric_Tricks.ahk   (exit 0 = all ok, 14 = a check failed)
; Print is a +Console fork built-in. On stock alpha add:
;   Print(fmt := "", args*) => FileAppend((args.Length ? Format(fmt, args*) : fmt) "`n", "*")

tally := {fails: 0}
Expect(label, got, want) {
    ok := String(got) == String(want)
    tally.fails += !ok
    Print("{} {}: {}", ok ? "ok  " : "FAIL", label, got)
}

; --- 1. Reinterpret cast in a single expression ------------------------------
; A numeric class instance has a Ptr, and At accepts anything with a Ptr.
Expect("1 float bits", Format("{:X}", Int32.At(Float32(1.0)).__Value), "3F800000")
Expect("1 bits to float", Round(Float32.At(Int32(0x40490FDB)).__Value, 5), "3.14159")

; --- 2. C-style casts --------------------------------------------------------
Cast(T, v) => T(v).__Value
Expect("2 casts", Cast(UInt8, 300) " " Cast(Int16, 40000) " " Cast(Int32, 3.99) " " Cast(UInt32, -1), "44 -25536 3 4294967295")

; --- 3. Quake's fast inverse square root, with a real union ------------------
struct Pun {
    union {
        f : Float32
        i : Int32
    }
}
Q_rsqrt(x) {
    u := Pun()
    u.f := x
    u.i := 0x5f3759df - (u.i >> 1)
    return u.f * (1.5 - 0.5 * x * u.f * u.f)
}
Expect("3 Q_rsqrt(4)", Round(Q_rsqrt(4.0), 5), "0.49915")

; --- 4. Hex dump of any struct: an array class sized at run time -------------
struct PtS {
    x : Int32
    y : Int32
}
Hex(s) {
    out := "", bytes := UInt8[s.Size].At(s)
    loop s.Size
        out .= Format("{:02X}", bytes[A_Index])
    return out
}
Expect("4 hex dump", Hex(PtS(0x11223344, 0x5566)) " " Hex(Float32(1.0)), "4433221166550000 0000803F")

; --- 5. Edit a string in place through a UInt16 view -------------------------
text := "hello world"
chars := UInt16[StrLen(text)].At(StrPtr(text))
chars[1] -= 32, chars[7] -= 32
Expect("5 in-place string", text, "Hello World")

; --- 6. A callable struct: a function object in 16 bytes ---------------------
struct Poly {
    a : Float64
    b : Float64
    Call(x) => this.a * x + this.b
}
line := Poly(2, 1)
Expect("6 callable struct", line(10) " size " line.Size, "21.0 size 16")

; --- 7. Build a struct from a schema string; %name% resolves the class -------
MakeStruct(name, spec) {
    cls := Class(name, Struct)
    for part in StrSplit(spec, " ") {
        kv := StrSplit(part, ":")
        DefineProp(cls.Prototype, kv[1], {Type: %kv[2]%})
    }
    return cls
}
Hdr := MakeStruct("Hdr", "magic:UInt16 flags:UInt8 len:UInt32 ratio:Float64")
h1 := Hdr(0x4D5A, 1, 4096, 0.5)
Expect("7 schema struct", Type(h1) " " h1.Size " " NumGet(h1.Ptr, 4, "UInt"), "Hdr 16 4096")

; --- 8. try and switch as expressions ----------------------------------------
safe := (() {
    try
        return 10 // 0
    catch
        return "fallback"
})()
kind := ((v) {
    switch Type(v) {
        case "Integer": return "int"
        case "Float": return "float"
        default: return "other"
    }
})(3.5)
Expect("8 try/switch expr", safe " " kind, "fallback float")

; --- 9. Private state: static inside an anonymous block function -------------
counter := () {
    static n := 0
    return ++n
}
counter(), counter()
Expect("9 static in lambda", counter(), 3)

; --- 10. Optional hooks and feature detection --------------------------------
noHooks := {}
Expect("10 optional global", (PluginInit?)("x") ?? "no plugin", "no plugin")
Expect("10 optional method", (noHooks.onDone?)(1) ?? "no hook", "no hook")
Expect("10 feature detect", (UInt64? ?? Int64).Prototype.__Class, "Int64")

; --- 11. Fallback chain across calls that return nothing ---------------------
EnvPort() {
}
ArgPort() => 9090
Expect("11 fallback chain", (EnvPort() ?? 8080) " " (EnvPort() ?? ArgPort() ?? 8080), "8080 9090")

; --- 12. Memoization in the function's own expression ------------------------
memo := Map()
Fib(n) => memo[n] ??= n < 2 ? n : Fib(n - 1) + Fib(n - 2)
Expect("12 memo Fib(80)", Fib(80), "23416728348467685")

; --- 13. Destructuring into struct fields and properties ---------------------
Unpack(arr, refs*) {
    for i, r in refs
        %r% := arr[i]
}
box := PtS(), bag := {}
Unpack([10, 20, "thirty"], &box.x, &box.y, &bag.label)
Expect("13 destructure", box.x "," box.y "," bag.label, "10,20,thirty")

; --- 14. A reactive signal: %obj% and ByRef both go through __Value ----------
class Signal {
    __New(v) => (this._v := v, this.subs := [])
    __Value {
        get => this._v
        set {
            this._v := value
            for f in this.subs
                f(value)
        }
    }
}
seen := []
temp := Signal(20)
temp.subs.Push(v => seen.Push(v))
%temp% := 25
Bump(&x) => x += 1
Bump(temp)
Expect("14 signal", seen[1] "," seen[2] " doubled " (%temp% * 2), "25,26 doubled 52")

; --- 15. A reference to a property runs its setter ---------------------------
class Therm {
    _c := 0
    log := ""
    C {
        get => this._c
        set => (this.log .= "set" value " ", this._c := value)
    }
}
th := Therm()
Bump5(&v) => v += 5
Bump5(&th.C)
ref := &th.C
%ref% := 99
Expect("15 PropRef", Type(ref) " [" th.log "]", "PropRef [set5 set99 ]")

; --- 16. Lazy property in a single line --------------------------------------
class Cfg {
    static loads := 0
    Data => this._d ??= (Cfg.loads++, Map("k", 42))
}
cfg1 := Cfg()
first := cfg1.Data["k"], again := cfg1.Data["k"]
Expect("16 lazy property", first + again " loads " Cfg.loads, "84 loads 1")

; --- 17. Three-state returns: value, empty string, nothing -------------------
Lookup(k) {
    static m := Map("empty", "", "zero", 0)
    if m.Has(k)
        return m[k]
}
Show(k) => IsSet(Lookup(k)) ? "[" Lookup(k) "]" : "missing"
Expect("17 tri-state", Show("empty") Show("zero") Show("nope"), "[][0]missing")

; --- 18. A loop that ends when the producer returns nothing ------------------
queue := [3, 1, 2]
Next() {
    if queue.Length
        return queue.Pop()
}
drained := ""
while IsSet(item := (Next()?))
    drained .= item
Expect("18 while IsSet", drained, "213")

; --- 19. A block function as a default parameter -----------------------------
Apply(x, fn := (v) {
    return v * 2
}) => fn(x)
Expect("19 block default", Apply(4) " " Apply(4, v => v + 1), "8 5")

; --- 20. Named function expression: recursion without a separate definition --
factorial := FactRec(n) {
    return n <= 1 ? 1 : n * FactRec(n - 1)
}
Expect("20 named expr", factorial(10), 3628800)
Expect("20 recursive IIFE", (FibR(n) => n < 2 ? n : FibR(n - 1) + FibR(n - 2))(15), 610)

; --- 21. for over a struct array through an enumerator closure ---------------
Each(arr) {
    i := 0
    return (&v) => ++i <= arr.Length ? (v := arr[i], true) : false
}
dots := PtS[3]()
loop 3
    dots[A_Index].x := A_Index, dots[A_Index].y := A_Index * A_Index
dot := 0
for p in Each(dots)
    dot += p.x * p.y
Expect("21 struct array for", dot, 36)

; --- 22. Function-local import aliases ---------------------------------------
Expect("22 local aliases", ShapeTotal() " " IsSet(Circ), "9.14 0")

Print(tally.fails ? "FAILED: " tally.fails : "all tricks ok")
ExitApp(tally.fails ? 14 : 0)

ShapeTotal() {
    #Import Geometry {CircleArea as Circ, RectArea as Rect}
    return Round(Circ(1) + Rect(2, 3), 2)
}

#Module Geometry
CircleArea(r) => 3.14159 * r * r
RectArea(w, h) => w * h
