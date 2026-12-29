;@claim: Taking & of a nested struct or numeric-subclass field returns the embedded object itself at its byte offset, while & on a primitive or pointer field returns a PropRef.
;@category: struct
;@source: novel
;@novel-check: grep "Type\(&\w+\.\w+|&\w+\.\w+.*Ptr" in posts, wiki, examples, docs/alpha and qa/tests found no match
;@mutate: rsc.Ptr - n.Ptr = 8 => rsc.Ptr - n.Ptr = 4
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
struct Pt {
    x : Int32
    y : Int32
}
Scaled := Class("Scaled", Int32)
struct Node {
    pt : Pt
    sc : Scaled
    raw : Int32
    next : Node.Ptr
}
n := Node()
n.pt.x := 11, n.sc := 22, n.raw := 33
rpt := &n.pt, rsc := &n.sc, rraw := &n.raw, rnext := &n.next
Chk(Type(rpt) = "Pt" && rpt.Ptr = n.Ptr && Type(rsc) = "Scaled" && rsc.Ptr - n.Ptr = 8 && Type(rraw) = "PropRef" && Type(rnext) = "PropRef")
Print("PASS 329")
