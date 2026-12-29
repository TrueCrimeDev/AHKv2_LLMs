; alpha.40: either branch of a standalone ternary may return no value
;
; Alpha.39 threw UnsetError "No value was returned." unless the call that ran
; was the last one in the expression.
#Requires AutoHotkey v2.1-alpha.40

class Door {
    IsOpen := false
    Open() {
        this.IsOpen := true
        Print("opening")
    }
    Close() {
        this.IsOpen := false
        Print("closing")
    }
    Toggle() {
        (this.IsOpen) ? this.Close() : this.Open()
    }
}

; Open and Close return nothing. The first Toggle takes the last branch, which
; worked before. The second takes the first branch, which is the fixed case.
front := Door()
front.Toggle()
front.Toggle()

; Nested ternaries follow the same rule.
Low() {
    Print("low")
}
High() {
    Print("high")
}
Normal() {
    Print("normal")
}
for n in [5, 50, 95]
    (n < 10) ? Low() : (n > 90) ? High() : Normal()

; An assignment still needs a value, so this one throws after Low has run.
try
    result := front.IsOpen ? 1 : Low()
catch UnsetError as e
    Print("assignment: {}", e.Message)
