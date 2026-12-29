; alpha.40: RegEx accepts U+FC00 to U+FFFF at the edge of a string
;
; v2.0.32 added a check for invalid UTF-16 that also rejected these valid
; characters, and alpha.39 included it. The range holds the byte order mark
; U+FEFF and the replacement character U+FFFD. The error was
; "PCRE execution error."
#Requires AutoHotkey v2.1-alpha.40

bom := Chr(0xFEFF), bad := Chr(0xFFFD)

; A byte order mark at the start of text that was read or pasted.
text := bom "name=ada"
clean := RegExReplace(text, "^" bom)
Print("strip BOM: {} -> {} characters, starts with '{}'", StrLen(text), StrLen(clean), SubStr(clean, 1, 4))

; A replacement character at the end shows that decoding cut a character short.
for sample in ["complete", "cut off" bad]
    Print("'{}' damaged: {}", RTrim(sample, bad), RegExMatch(sample, bad "$") ? "yes" : "no")

; Fullwidth punctuation is in the range too.
Print("fullwidth: {}", RegExReplace(Chr(0xFF01) "stop" Chr(0xFF01), "[" Chr(0xFF01) "]", "!"))
