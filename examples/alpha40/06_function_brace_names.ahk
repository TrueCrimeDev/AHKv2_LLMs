; alpha.40: a function's opening brace is shown with the function's name
;
; Error dialogs and ListLines show  Name(...) {  where alpha.39 showed  {
; _ScriptGetLines returns the same text, so a script can read it.
#Requires AutoHotkey v2.1-alpha.40

Load(path, retries := 3) {
    return path
}
Save(path) {
    if (path = "") {
        return false
    }
    return true
}

; Print the lines around one statement in each function. The first line names
; the function, and the brace of the if inside Save is still shown as "{".
for number in [8, 12] {
    Print("around line {}:", number)
    for line in _ScriptGetLines(A_LineFile, number, 3)
        Print("  {:2}  {}", line.Number, StrReplace(line.Text, Chr(0x2026), "..."))
}
