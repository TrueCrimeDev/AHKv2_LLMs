;@claim: An unset maybe-variable short-circuits comparisons and logical operators to no value, including (u? || 5) and (u? && 1), while short-circuited right arms (1 || u?) and (0 && u?) still yield 1 and 0.
;@category: unset
;@source: fork docs/alpha/v2.1-alpha.29.md
;@mutate: (1 || u?) = 1 => (1 || u?) = 0
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
u := unset
Chk(!IsSet(u? > 0) && !IsSet(u? = 1) && !IsSet(u? != 1) && !IsSet(u? || 5) && !IsSet(u? && 1) && (1 || u?) = 1 && (0 && u?) = 0)
Print("PASS 354")
