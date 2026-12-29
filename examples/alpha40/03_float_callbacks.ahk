; alpha.40: CallbackCreate reads Float32/Float64 parameters correctly on x64
;
; Native x64 code passes the first four floating-point arguments in xmm0-xmm3.
; Alpha.39 read them from the integer registers. DllCall fills both sets, so
; only a native caller showed the bug. The thunk below acts as that caller.
#Requires AutoHotkey v2.1-alpha.40

if A_PtrSize != 8 {
    Print("This example needs the 64-bit engine.")
    ExitApp()
}

; mov rax,rcx / movsd xmm0,[rdx] / movsd xmm1,[rdx+8] / xor ecx,ecx
; xor edx,edx / jmp rax
code := [0x48, 0x89, 0xC8, 0xF2, 0x0F, 0x10, 0x02, 0xF2, 0x0F, 0x10, 0x4A, 0x08
    , 0x31, 0xC9, 0x31, 0xD2, 0xFF, 0xE0]
thunk := DllCall("VirtualAlloc", "Ptr", 0, "UPtr", code.Length, "UInt", 0x3000, "UInt", 0x40, "Ptr")
for i, b in code
    NumPut("UChar", b, thunk, i - 1)

; Calls fn(x, y) the way compiled code does: the values are only in xmm0/xmm1.
NativeCall(fn, x, y) {
    args := Buffer(16)
    NumPut("Double", x, "Double", y, args)
    cb := CallbackCreate(fn, , [Float64, Float64, Float64])
    try
        return DllCall(thunk, "Ptr", cb, "Ptr", args, "Double")
    finally
        CallbackFree(cb)
}

Print("add:        {}", NativeCall((a, b) => a + b, 1.5, 2.25))
Print("hypotenuse: {}", NativeCall((a, b) => Sqrt(a * a + b * b), 3.0, 4.0))
Print("power:      {}", NativeCall((a, b) => a ** b, 2.0, 0.5))

DllCall("VirtualFree", "Ptr", thunk, "UPtr", 0, "UInt", 0x8000)
