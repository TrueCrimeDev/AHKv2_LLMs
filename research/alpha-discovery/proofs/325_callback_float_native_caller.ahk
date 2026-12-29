;@claim: On x64 a typed callback reads Float64 parameters from the xmm registers, so a native caller that leaves the integer registers empty still delivers them.
;@category: builtin
;@source: fork docs/alpha/v2.1-alpha.40.md
;@mutate: = 3.75 => = 0.0
#Requires AutoHotkey v2.1-alpha.40
Chk(c) => c ? 0 : ExitApp(14)
; mov rax,rcx / movsd xmm0,[rdx] / movsd xmm1,[rdx+8] / xor ecx,ecx / xor edx,edx / jmp rax
code := [0x48,0x89,0xC8, 0xF2,0x0F,0x10,0x02, 0xF2,0x0F,0x10,0x4A,0x08, 0x31,0xC9, 0x31,0xD2, 0xFF,0xE0]
p := DllCall("VirtualAlloc", "Ptr", 0, "UPtr", 64, "UInt", 0x3000, "UInt", 0x40, "Ptr")
thunk := UInt8[code.Length].At(p)
for i, b in code
    thunk[i] := b
args := Float64[2]()
args[1] := 1.5, args[2] := 2.25
cb := CallbackCreate((a, b) => a + b, , [Float64, Float64, Float64])
got := DllCall(p, "Ptr", cb, "Ptr", args, Float64)
CallbackFree(cb)
Chk(A_PtrSize = 8 && got = 3.75)
Print("PASS 325")
