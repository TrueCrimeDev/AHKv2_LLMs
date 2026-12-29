;@claim: A typed callback with an Int32 return can drive EnumWindows and stop the enumeration by returning false.
;@category: builtin
;@source: novel
;@novel-check: grep "EnumWindows" in posts, wiki, examples, advent found no match
;@mutate: count = 3 => count = 1
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
count := 0
Each(hwnd, lp) {
    global count += 1
    return count < 3
}
cb := CallbackCreate(Each, , [IntPtr, IntPtr, Int32])
DllCall("EnumWindows", "Ptr", cb, "Ptr", 0)
CallbackFree(cb)
Chk(count = 3)
Print("PASS 169")
