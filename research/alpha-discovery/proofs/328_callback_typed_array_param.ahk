;@claim: CallbackCreate accepts a typed array class as a pointer-passed parameter type and rejects it as a return type with ValueError.
;@category: builtin
;@source: novel
;@novel-check: grep "CallbackCreate[^\n]*\[[^\]]*\[" in posts, wiki, examples, docs/alpha and qa/tests found no match; docs/alpha/v2.1-alpha.37.md notes it was unverified
;@mutate: res = 47 => res = 48
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
cb := CallbackCreate((a) => a[1] * 10 + a[2], , [Int32[2], Int32])
arr := Int32[2]()
arr[1] := 4, arr[2] := 7
res := DllCall(cb, "Ptr", arr, Int32)
CallbackFree(cb)
retErr := ""
try CallbackCreate(() => arr, , [Int32[2]])
catch Error as e
    retErr := Type(e)
Chk(res = 47 && retErr = "ValueError")
Print("PASS 328")
