;@claim: A struct body can declare static variables and methods alongside its typed fields.
;@category: struct
;@source: novel
;@novel-check: grep "static" inside struct bodies in posts, wiki, examples, advent found none; static hits are all ordinary classes
;@mutate: PT.Count = 2 => PT.Count = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    static Count := 0
    x : Int32
    y : Int32
    Sum() => this.x + this.y
    static Make(v) => (PT.Count += 1, PT(v, v))
}
a := PT.Make(4)
b := PT.Make(5)
Chk(a.Sum() = 8 && PT.Count = 2 && b.Size = 8)
Print("PASS 051")
