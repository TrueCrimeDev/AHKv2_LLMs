;@claim: A struct can hold a pointer to its own type, which allows walking a linked list through typed fields.
;@category: struct
;@source: advent/alpha/day2.md
;@mutate: s = "1,2,3," => s = "1,2,"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct Node {
    val : Int32
    next : Node.Ptr
}
a := Node(), b := Node(), c2 := Node()
a.val := 1, b.val := 2, c2.val := 3
a.next := b, b.next := c2
s := "", cur := a
loop 5 {
    s .= cur.val ","
    if !IsSet(cur.next)
        break
    cur := cur.next
}
Chk(s = "1,2,3," && a.next.Ptr = b.Ptr)
Print("PASS 138")
