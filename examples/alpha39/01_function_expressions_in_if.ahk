; alpha.39: a function definition expression can be the body of if/else
;
; Alpha.38 stopped at load time with "Unexpected function" when a definition
; such as  f := Name() { ... }  was the single statement under an if or else.
#Requires AutoHotkey v2.1-alpha.39

; Choose an implementation once, then call it without testing again.
MakeFormatter(style) {
    if style = "bytes"
        fmt := Bytes(n) {
            units := ["B", "KB", "MB", "GB"]
            i := 1
            while n >= 1024 && i < units.Length
                n /= 1024, i++
            return Round(n, 1) " " units[i]
        }
    else if style = "clock"
        fmt := Clock(n) {
            return Format("{:02}:{:02}:{:02}", n // 3600, Mod(n // 60, 60), Mod(n, 60))
        }
    else
        fmt := Plain(n) => String(n)
    return fmt
}

for style in ["bytes", "clock", "plain"] {
    fmt := MakeFormatter(style)
    Print("{}: {} -> {}", style, fmt.Name, fmt(98765))
}

; The definition is still a closure, so each branch can capture local state.
MakeStepper(step, wrapAt := 0) {
    n := 0
    if wrapAt
        next := Wrapping() {
            n := Mod(n + step, wrapAt)
            return n
        }
    else
        next := Growing() => n += step
    return next
}
wrapping := MakeStepper(4, 10), growing := MakeStepper(4)
Loop 4
    Print("step {}: wrapping {}, growing {}", A_Index, wrapping(), growing())
