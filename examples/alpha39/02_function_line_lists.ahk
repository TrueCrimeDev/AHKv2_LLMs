; alpha.39: each function body is its own list of lines
;
; Function bodies are unlinked from the code around them while the script
; loads. Error dialogs and ListLines no longer mix the two. _ScriptGetLines
; walks the same links, so it shows the change without opening a window.
#Requires AutoHotkey v2.1-alpha.39

before := 1
Area(w, h) {
    size := w * h
    return size
}
after := 2

Show(label, lines) {
    Print(label)
    for line in lines
        Print("  {:2}  {}", line.Number, line.Text)
}

; Three lines either side of a line inside Area. The range stops at its braces.
Show("around line 10:", _ScriptGetLines(A_LineFile, 10, 3))

; One line either side of the line after Area. The range steps over the body.
Show("around line 13:", _ScriptGetLines(A_LineFile, 13, 1))
