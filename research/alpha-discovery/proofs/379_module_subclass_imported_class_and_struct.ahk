;@claim: Both a class and a struct can extend an imported class or struct alias from another module while preserving super calls, memory layout and is checks.
;@category: module
;@source: novel
;@novel-check: grep "#Import.*\n.*extends|extends.*#Import" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: v.Size = 12 => v.Size = 8
#Requires AutoHotkey v2.1-alpha.37
#Module TypesM
class Animal {
    Speak() => "base"
}
struct Vec2 {
    x : Int32
    y : Int32
}
#Module __Main
#Import TypesM {Animal as BaseA, Vec2 as V2}
Chk(c) => c ? 0 : ExitApp(14)
class Dog extends BaseA {
    Speak() => super.Speak() ":woof"
}
struct Vec3 extends V2 {
    z : Int32
}
d := Dog(), v := Vec3(1, 2, 3)
Chk(d.Speak() = "base:woof" && (d is BaseA) && v.z = 3 && v.Size = 12 && (v is V2))
Print("PASS 379")
