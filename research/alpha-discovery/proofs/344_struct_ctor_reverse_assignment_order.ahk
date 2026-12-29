;@claim: Struct.Prototype.__New assigns typed fields in reverse declaration order, so in a union the earlier-declared field overwrites the later one.
;@category: struct
;@source: novel
;@novel-check: grep "__New.*reverse|reverse.*field|union.*__New|last.*first.*struct" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: log = "2:20 1:10 " => log = "1:10 2:20 "
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
log := ""
Set1(this, v) {
    global log .= "1:" v " "
    NumPut("Int", v, this.Ptr)
}
Set2(this, v) {
    global log .= "2:" v " "
    NumPut("Int", v, this.Ptr)
}
T1 := Class("T1", Int32), DefineProp(T1.Prototype, "__Value", {Set: Set1})
T2 := Class("T2", Int32), DefineProp(T2.Prototype, "__Value", {Set: Set2})
struct Tr {
    a : T1
    b : T2
}
struct Ord {
    union {
        u1 : Int32
        u2 : Int32
    }
}
t := Tr(10, 20)
o := Ord(2, 3)
Chk(log = "2:20 1:10 " && o.u1 = 2 && o.u2 = 2)
Print("PASS 344")
