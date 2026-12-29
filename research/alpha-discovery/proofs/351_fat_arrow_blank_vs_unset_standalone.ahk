;@claim: A standalone call to a fat-arrow wrapper succeeds when the wrapped function never returns a value, but throws UnsetError when it has a return expression and falls through.
;@category: unset
;@source: novel
;@novel-check: grep "mHasExplicitReturn|throw UnsetError.*=>|=> .*Maybe" in posts, wiki, examples, docs/alpha and qa/tests found no match for this standalone distinction
;@mutate: r2 = "UnsetError" => r2 = "ok"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
PureVoid() {
    x := 1
}
MaybeVal(flag) {
    if flag
        return 7
}
WrapPure() => PureVoid()
WrapMaybe(flag) => MaybeVal(flag)
r1 := "ok", r2 := "ok"
try WrapPure()
catch Error as e
    r1 := Type(e)
try WrapMaybe(0)
catch Error as e
    r2 := Type(e)
Chk(r1 = "ok" && r2 = "UnsetError" && WrapMaybe(1) = 7)
Print("PASS 351")
