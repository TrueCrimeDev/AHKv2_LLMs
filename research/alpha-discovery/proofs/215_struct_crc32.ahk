;@claim: A struct's bytes can be checksummed in place by passing the instance to ntdll RtlComputeCrc32.
;@category: builtin
;@source: novel
;@novel-check: grep "Crc32" in posts, wiki, examples, advent found no match
;@mutate: crc = 1691307997 => crc = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
struct PT {
    x : Int32
    y : Int32
}
a := PT(3, 4)
crc := DllCall("ntdll\RtlComputeCrc32", "UInt", 0, "Ptr", a, "UInt", a.Size, "UInt")
Chk(crc = 1691307997)
Print("PASS 215")
