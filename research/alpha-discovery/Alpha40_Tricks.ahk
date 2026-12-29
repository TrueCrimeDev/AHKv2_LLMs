#Requires AutoHotkey v2.1-alpha.40
; Tricks that need v2.1-alpha.40. Companion to Alpha_Esoteric_Tricks.ahk; every section checks its own result.
; Run:  AutoHotkey64Console.exe /Headless Alpha40_Tricks.ahk   (exit 0 = all ok, 14 = a check failed)
; Every section gives a different result on alpha.39. Section 7 uses _ScriptGetLines, a +Console fork built-in.
; Section 6 depends on a fork fix (5ef7cf91); stock alpha.40 drops the fourth argument.

tally := {fails: 0}
Expect(label, got, want) {
    ok := String(got) == String(want)
    tally.fails += !ok
    Print("{} {}: {}", ok ? "ok  " : "FAIL", label, got)
}

; 1. A ternary chain as a statement-level switch over procedures.
; Each arm is a call that returns nothing. Alpha.39 threw unless the call that ran was the last one written.
trail := ""
Up() {
    global trail .= "U"
}
Down() {
    global trail .= "D"
}
Hold() {
    global trail .= "-"
}
for delta in [3, -1, 0, 7]
    (delta > 0) ? Up() : (delta < 0) ? Down() : Hold()
Expect("1 void dispatch", trail, "UD-U")

; 2. A one-armed conditional call: unset is a legal arm.
; A line that starts "load > 100 ? ..." is a syntax error, so the condition goes in parentheses.
alerts := ""
Alert(s) {
    global alerts .= s " "
}
load := 150
(load > 100) ? Alert("high") : unset
(load < 0) ? Alert("negative") : unset
Expect("2 one-armed call", alerts, "high ")

; 3. A procedure can share a ternary with a plain value. Alpha.39 threw when the procedure was the arm that ran.
ready := 1
ready ? Alert("go") : 0
Expect("3 mixed arms", alerts, "high go ")

; 4. A module body as an on-demand initializer, and 5. modules that refer to each other.
; Modules run last-defined first, so App and Ping run before Cfg and Pong. Their first touch of an
; imported function runs the provider in the middle of that statement. The trace is in section order below.
Expect("4 lazy module", EnvGet("A40_LAZY"), "app-start cfg-loaded 42 app-end ")
Expect("5 module cycle", EnvGet("A40_CYCLE"), "ping-start pong-body ping-end:pong ")

; 6. Two results from one native call: a callback returning a 16-byte struct, called with five arguments.
struct Span {
    lo : Int64
    hi : Int64
}
spanOf := CallbackCreate((a, b, c, d, e) => Span(Min(a, b, c, d, e), Max(a, b, c, d, e)), , [Int64, Int64, Int64, Int64, Int64, Span])
sp := DllCall(spanOf, Int64, 4, Int64, -9, Int64, 12, Int64, 30, Int64, 7, Span)
CallbackFree(spanOf)
Expect("6 struct return, 5 args", sp.lo " " sp.hi, "-9 30")

; 7. A function that finds its own name. The line holding a function's opening brace now reads "Name(…) {".
WhoAmI(line) {
    for rec in _ScriptGetLines(A_LineFile, line, line) {
        if rec.Number <= line && RegExMatch(rec.Text, "^(.+)\(\x{2026}\) \{$", &m)
            name := m[1]
    }
    return name
}
class Service {
    Start() {
        return WhoAmI(A_LineNumber)
    }
}
Standalone() {
    return WhoAmI(A_LineNumber)
}
Expect("7 who am I", Service().Start() " " Standalone(), "Service.Prototype.Start Standalone")

; 8. Validate a hotstring option string without creating a hotstring. Extra holds the text from the first bad character.
; A valid string becomes the default for hotstrings created later, as Hotstring(options) always did.
FirstBadOption(opts) {
    try
        Hotstring(opts)
    catch Error as e
        return e.Extra
    return ""
}
Expect("8 option check", "[" FirstBadOption("* ? O") "] [" FirstBadOption("* C Xq") "] [" FirstBadOption("K50 P9 foo") "]", "[] [q] [foo]")

; 9. Machine code calling a script function with floats. On x64 a native caller puts Float64 arguments
; in xmm0 and xmm1 only; alpha.39 read the integer registers and saw 0.0.
; mov rax,rcx / movsd xmm0,[rdx] / movsd xmm1,[rdx+8] / xor ecx,ecx / xor edx,edx / jmp rax
if A_PtrSize = 8 {
    opcodes := [0x48,0x89,0xC8, 0xF2,0x0F,0x10,0x02, 0xF2,0x0F,0x10,0x4A,0x08, 0x31,0xC9, 0x31,0xD2, 0xFF,0xE0]
    mem := DllCall("VirtualAlloc", "Ptr", 0, "UPtr", 64, "UInt", 0x3000, "UInt", 0x40, "Ptr")
    thunk := UInt8[opcodes.Length].At(mem)
    for i, op in opcodes
        thunk[i] := op
    pair := Float64[2]()
    pair[1] := 1.5, pair[2] := 2.25
    hyp := CallbackCreate((x, y) => Sqrt(x * x + y * y), , [Float64, Float64, Float64])
    Expect("9 native float call", Round(DllCall(mem, "Ptr", hyp, "Ptr", pair, Float64), 4), "2.7042")
    CallbackFree(hyp)
    DllCall("VirtualFree", "Ptr", mem, "UPtr", 0, "UInt", 0x8000)
}

Print(tally.fails ? "FAILED: " tally.fails : "all alpha.40 tricks ok")
ExitApp(tally.fails ? 14 : 0)

#Module Cfg
EnvSet("A40_LAZY", EnvGet("A40_LAZY") "cfg-loaded ")
table := Map("answer", 42)
Lookup(key) => table[key]

#Module App
#Import Cfg {Lookup}
EnvSet("A40_LAZY", EnvGet("A40_LAZY") "app-start ")
; Cfg runs inside this call, so the call must finish before the trace is read back.
answer := Lookup("answer")
EnvSet("A40_LAZY", EnvGet("A40_LAZY") answer " ")
EnvSet("A40_LAZY", EnvGet("A40_LAZY") "app-end ")

#Module Pong
#Import Ping {PingName}
EnvSet("A40_CYCLE", EnvGet("A40_CYCLE") "pong-body ")
back := PingName
PongName() => "pong"

#Module Ping
#Import Pong {PongName}
EnvSet("A40_CYCLE", EnvGet("A40_CYCLE") "ping-start ")
fwd := PongName
EnvSet("A40_CYCLE", EnvGet("A40_CYCLE") "ping-end:" fwd() " ")
PingName() => "ping"
