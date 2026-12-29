;@claim: ObjGetDataPtr returns no value for an object without structured data.
;@category: builtin
;@source: fork docs/alpha/v2.1-alpha.38.md
;@mutate: IsSet(ObjGetDataPtr({})) = 0 => IsSet(ObjGetDataPtr({})) = 1
#Requires AutoHotkey v2.1-alpha.38
Chk(c) => c ? 0 : ExitApp(14)
Chk(IsSet(ObjGetDataPtr({})) = 0 && IsSet(ObjGetDataPtr(Int32())) = 1)
Print("PASS 043")
