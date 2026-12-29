; alpha.41: fixes merged from v2.0.35
;
; FileGetSize and FileGetTime reject a path with wildcards. They used to
; return the values of the first match. Mod(-0x8000000000000000, -1) returns 0.
; On x64 alpha.40 it was a critical error that ended the script.
#Requires AutoHotkey v2.1-alpha.41

pattern := A_ScriptDir "\*.ahk"
for fn in [FileGetSize, FileGetTime] {
    try
        Print("{}: {}", fn.Name, fn(pattern))
    catch ValueError as e
        Print("{}: {}", fn.Name, e.Message)
}

; FileExist still takes a pattern. Use a file loop to get one file's details.
Print("FileExist finds a match: {}", FileExist(pattern) ? "yes" : "no")
newest := "", stamp := ""
Loop Files pattern
    if StrCompare(A_LoopFileTimeModified, stamp) >= 0
        stamp := A_LoopFileTimeModified, newest := A_LoopFileName
Print("file loop found a newest file: {}", newest != "" ? "yes" : "no")

Print("Mod(min Int64, -1) = {}", Mod(-0x8000000000000000, -1))
