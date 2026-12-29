;@claim: An unset maybe-variable propagates no value through unary, concatenation, bitwise, ternary condition, taken ternary arm and is operators, while an untaken ternary arm is skipped.
;@category: unset
;@source: fork docs/alpha/v2.1-alpha.29.md
;@mutate: (1 ? 42 : u?) = 42 => (1 ? 42 : u?) = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
u := unset
Chk(!IsSet(!u?) && !IsSet(-u?) && !IsSet(~u?) && !IsSet("a" u?) && !IsSet(u? | 1) && !IsSet(u? ? 1 : 2) && !IsSet(0 ? 42 : u?) && !IsSet(u? is Integer) && (1 ? 42 : u?) = 42)
Print("PASS 355")
