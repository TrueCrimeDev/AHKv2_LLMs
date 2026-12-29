# AlphaDiscovery report

Run date: 2026-12-05. Every number below came from `verify.py`.

## Result against the targets

| Target | Goal | Reached |
| :-- | --: | --: |
| Verified capabilities v2.1-alpha has and v2.0 lacks | 200 | **201** |
| Novel (not demonstrated in the source material) | 75 | **84** |
| Candidate claims tried | cap 400 | 207 |
| Rejected attempts | | 13 |

A full `python verify.py rebuild` from the `proofs` folder alone reproduced 201 verified, 84 novel, 0 failures. `python verify.py selftest` accepted the 3 known-good proofs and rejected the 3 canaries, each at the intended gate.

## Setup that was used

- ALPHA: `AutoHotkey64Console.exe` from the [+Console fork](https://github.com/TrueCrimeDev/AutoHotkey), reports `2.1-alpha.39+Console`, x64, SHA-256 starts `5c9a9eaad02712ce`.
- V20: a stock `AutoHotkey64.exe` that reports `2.0.21`, x64, SHA-256 starts `f36eceaf3bb4875a`.
- Sources read as leads: the AHKv2_LLMs repo from GitHub at commit `986df78`, the fork's `docs\alpha` notes (alpha.38 and alpha.39 in full, section headings for alpha.20 to alpha.36), and the example scripts for alpha.27 to alpha.37. `Weird_AHK` is not on this machine.
- Nothing was downloaded, installed, committed or pushed. All writes are inside this folder.

## Verified claims by category

| Category | Verified | Novel |
| :-- | --: | --: |
| struct | 64 | 33 |
| builtin | 42 | 18 |
| error | 26 | 16 |
| module | 24 | 9 |
| syntax | 22 | 4 |
| changed-behavior | 19 | 3 |
| unset | 4 | 1 |
| **Total** | **201** | **84** |

How each proof failed on v2.0.21: 139 at load time, 38 with a runtime error, 24 by a failed assertion. `CLAIMS.md` lists every claim with its id, category, source and v2.0 failure.

## The 20 discoveries with the most practical value

| Proof | Discovery | What it enables |
| :-- | :-- | :-- |
| 119, 222 | DllCall returns a struct by value, and a typed callback can return one | Calling APIs such as `div` that return small structs, with no manual unpacking |
| 155, 156 | Typed callbacks receive a struct by value or a `StructClass.Ptr` view | Enum and hook callbacks that read fields by name instead of NumGet offsets |
| 126 | `qsort` sorts a typed array through a typed cdecl callback | Native-speed sorting of numeric data held in typed arrays |
| 217, 218, 219 | `At` with pointer arithmetic gives slices, byte views and struct views over the same memory | Zero-copy parsing of binary formats, bit-pattern inspection |
| 220 | A `UInt16[N]` field works as an inline fixed string with StrPut and StrGet | Win32 structs with embedded `WCHAR[N]` names |
| 127, 214, 215, 216 | Struct instances go straight to memmove, memcmp, CRC32 and zero-memory | Copy, compare, checksum and reset, which structs lack as methods |
| 096, 097 | A struct can define `__Enum` and `__Item` | Vector and matrix types that work with `for` and indexing |
| 158, 159, 231 | `Class(name, Base)` builds struct, numeric and typed classes at run time | Layouts generated from a schema read at run time |
| 228 | A struct field can use a struct from another module as its type | Shared layout libraries kept in modules |
| 078, 210 | Imported variables are live two-way bindings | Module state shared without accessor functions, and a real trap if unexpected |
| 137, 138 | A null pointer field reads as no value | Linked-list walks that end on `IsSet`, no sentinel compare |
| 113, 117 | Typed fields accept default initializers in structs and classes | Structs that start with `cbSize` or version fields filled in |
| 229, 230 | Typed properties in ordinary classes inherit, and such instances have no `Ptr` | Objects with a native data block plus normal own properties |
| 162 | `ObjSetDataPtr` repoints a typed-class view | A single reusable cursor object walked across a buffer |
| 236 | `&struct.field` works as a ByRef argument | Helpers that update struct fields in place |
| 224, 225, 226, 304 | Map.Get, GetMethod, GetOwnPropDesc and DeleteProp return no value on a miss | Lookups written as `x ?? fallback` with no try block |
| 139, 141, 142 | A no-value call throws in `if`, as an argument and in an item assignment | Forgotten return branches fail where they happen |
| 040, 042, 270 | Float keys and Float indexes throw TypeError | Catches `n / 10` used as a key, which v2.0 stored silently |
| 048, 107, 110 | Narrow integers wrap, Float32 loses precision, Float to Int truncates | Knowing the silent conversions before trusting struct data |
| 044, 045, 099, 100 | Structs are not Objects: no DefineProp, no Clone, no ToString, identity equality | Avoids the most likely wrong assumptions when treating structs as objects |

## Every rejected claim

Six claims never verified. These are wrong beliefs about alpha, caught by the gates:

| Id | Claim | Gate | Reason |
| :-- | :-- | :-- | :-- |
| 059 | DefineProp throws ValueError for an unknown descriptor key | differential | Same on v2.0.21 |
| 143 | Assigning an unset maybe-variable clears the target | differential | Same on v2.0.21 |
| 144 | A maybe-variable in an array literal makes an empty slot | differential | Same on v2.0.21 |
| 146 | Default parameter values can be expressions | differential | Same on v2.0.21 |
| 258 | IsSet accepts an expression ending in `?` | differential | Same on v2.0.21 |
| 297 | A struct field can be a 2D typed array | parse | "Invalid class variable declaration", although the 2D array class itself works (proof 104) |

Seven more attempts failed and were later verified after a correction. All seven were my errors, not interpreter behavior:

| Id | Gate | What was wrong |
| :-- | :-- | :-- |
| 006, 018, 182 | parse | A variable name collided with a struct name (names are case-insensitive) |
| 014 | run | I called `S.Prototype.DefineProp`. Struct prototypes have no such method; the function form `DefineProp(S.Prototype, ...)` is required |
| 137, 231 | format | The `;@mutate` text did not occur in the body |
| 165 | parse | `(o?.a.b)` needs a trailing `??` when used as an argument |

Probe-only findings that never became proofs: `class X extends Int32` fails at load with "Invalid base", `union` is not a top-level keyword, a `struct` block cannot be nested inside a `union` block, `&array[i]` is not allowed, `static n : Int32` is not allowed, and there are no `UInt64` or `UIntPtr` classes.

## What was never verified

- **Stock upstream alpha.** Every proof ran on the +Console fork only. The fork carries its own fixes, so a proof could behave differently on stock alpha.39. Proofs use no fork-only built-in except `Print`.
- **Minimum alpha version.** `#Requires` is alpha.37 for 184 proofs, alpha.38 for 16 and alpha.39 for 1. That is the version I targeted, not a tested minimum. No proof was run on an older alpha.
- **32-bit.** All runs were x64. Sizes that depend on pointer width were only checked at 8 bytes.
- **Independent audit.** No second model has reviewed the ledger, and there are no hidden test cases.
- **The fork's `qa\tests` folder as a novelty bar.** It holds about 1,045 assertions. Some claims marked novel are probably pinned there.
- **File-based modules** (`#Import "file.ahk"`, search paths, `#Module __Init`), GUI changes, hotkey changes and COM changes. The single-file, headless proof format excludes them.

## Weaknesses in the verifier

1. **The differential gate often proves less than the claim.** 139 of 201 proofs fail on v2.0 at load time, usually on the first alpha-only token (`struct`, `#Module`, `??` on an expression). The gate shows the proof needs alpha. It does not show that the specific claimed behavior is what v2.0 lacks. The 24 assert-type proofs are the strong ones: valid v2.0 syntax, different result.
2. **Novelty is not checked by the verifier.** I ran each search by hand against posts, wiki, examples and advent, and against the fork's `docs\alpha` for some. The verifier only requires that a `;@novel-check` line exists.
3. **Deduplication is judgment.** The verifier blocks identical files only. Some claims are close neighbors, such as the four memory-API proofs (127, 214, 215, 216) and the four "returns no value on a miss" proofs (224, 225, 226, 304).
4. **Mutation checks a single literal that I chose.** It proves the assertion runs and can fail. It does not prove every condition in a multi-part check is live.
5. **A few proofs depend on the machine.** 169 needs at least three top-level windows. 175 and 193 rely on the script's hidden main window. 019, 201 and 202 check that the year is after 2000.
6. **The banned-token list is a regex.** It is a guard against accidents, not a sandbox.

## 15 proofs that would make good benchmark tasks or puzzle seeds

| Proof | Why |
| :-- | :-- |
| 021, 139 | Predict the result of using a function with no return value. Models trained on v2.0 answer empty string and false. |
| 141 | Predict `G(Nil())` with an optional parameter. The intuitive answer, "omitted", is wrong. |
| 026 | RegExMatch output variable after a miss. A v2.0 habit gives the wrong `IsSet` answer. |
| 040, 270 | Float Map keys. Good repair task: code that buckets by `n / 10`. |
| 224 | `Map.Get` miss without a default. Error type differs from v2.0. |
| 044, 045 | "Clone this struct" as a task. The correct answer needs memmove (127). |
| 047 | "Sum a typed array". A `for` loop throws; the solver must index. |
| 048, 110 | Predict stored values after overflow and Float assignment. Pure execution prediction. |
| 099, 101 | Struct equality and Map-key identity. Feeds a "dedupe points" puzzle. |
| 104 with rejected 297 | 2D array class works, 2D array field does not. A layout puzzle with a trap. |
| 137, 138 | Linked list walk that must stop on a null pointer field. |
| 078, 210 | Predict a module variable after the importer and the module both write it. |
| 080, 233 | Introspect a module object. Props, HasProp and IsSet each answer differently. |
| 096, 097 | Implement an iterable, indexable vector struct. A contract-style task. |
| 126 | Sort a typed array without copying to an Array. Needs a typed cdecl callback. |

## Alpha.40 addendum (2026-12-08)

The ALPHA binary now reports `2.1-alpha.40+Console`. A full `rebuild` on it re-verified all 201 earlier proofs with 0 failures, and `Alpha_Esoteric_Tricks.ahk` still passes. Alpha.40 is a fix release, so nothing earlier changed.

Batches `b10` and `b11` added 14 proofs (314 to 327), 6 of them novel. The ledger now holds 215 verified, 90 novel. Five first attempts were rejected at the run gate (318 to 322): they logged through `A_Args` from inside a module, and a module cannot see `A_Args`. That became proof 327.

Each new proof was also run on the alpha.39 engine (`AutoHotkey64Console.7d6bc796.bak`). `verify.py` does not do this; it was a manual step.

| Proof | Discovery | Alpha.39 |
| :-- | :-- | :-- |
| 314 | A standalone ternary runs calls that return nothing in any arm, nested or not | UnsetError |
| 315 | `(cond) ? Act() : unset` is a one-armed conditional call | UnsetError |
| 316 | `cond ? Act() : 0` pairs a procedure with a plain value | UnsetError |
| 317 | The same ternary still throws in `return`, an assignment and a fat-arrow body, while `F() => Act()` returns nothing | same |
| 318, 319 | Calling or reading an imported function runs the providing module at that point | "has not been assigned a value" |
| 320 | Modules run last-defined first, `__Main` last; an import alone runs nothing early | same |
| 321 | The trigger is execution: a reference in an untaken branch or uncalled function runs nothing | assertion fails |
| 322 | Two modules can reference each other's functions; the second runs once inside the first | assertion fails |
| 323, 324 | A struct over 8 bytes comes back intact from a call with four or more arguments, or with float parameters | wrong values |
| 325 | A native caller can pass Float64 to a callback in xmm registers only | callback saw 0.0 |
| 326 | `Hotstring()` rejects an unknown option and reports the text from the first bad character | accepted |
| 327 | `A_Args` is a `__Main` global, invisible to other modules | same |

Limits of this addendum:

- 323 and 324 depend on fork fixes `5ef7cf91` and `574ae173`. Stock alpha.40 has the upstream bug.
- 326 also holds on v2.0.32 and later. The V20 binary is 2.0.21, so the differential gate passed it.
- The alpha.40 RegEx fix (U+FC00 to U+FFFF at the edge of a pattern or haystack) has no proof: it behaves the same on 2.0.21, so the differential gate would reject it. It was probed by hand: alpha.39 throws "PCRE execution error", alpha.40 matches.
- The function-name brace text (`Name(…) {`) has no proof because `_ScriptGetLines` is on the banned list. `Alpha40_Tricks.ahk` section 7 exercises it.
- Probe-only findings, the same on alpha.39: `v > 0 ? A() : B()` is a syntax error as a statement and `(v > 0) ? A() : B()` works; a line that starts with `!` joins the line above as a continuation, so `!t ? A() : B()` needs parentheses too; `t && Act()` and `t || Act()` are syntax errors as statements; `x := 0, t ? U() : G(), x := 2` still throws; a module's body can run in the middle of an expression, so `EnvSet(k, EnvGet(k) Imported())` reads the old value before the module writes.

`Alpha40_Tricks.ahk` holds nine runnable tricks built on these. It exits 0 on alpha.40 and fails to finish on alpha.39.

## Deep-dive passes addendum (2026-12-09)

Three focused discovery passes (`b12` structs/views/packing, `b13` unset/PropRef/operators/strict collections, `b14` modules/compatibility/Props/DllCall/`ahk_opt`, plus `b15` for the 4 fixed first attempts and split proof 392) added **65 verified proofs** (328 to 392), **26 of them novel**, on `AutoHotkey v2.1-alpha.40+Console` (`61e6223fcbb3`, x64) against `2.0.21`. Novelty was checked by grepping `AHKv2_LLMs` (`posts`, `wiki`, `examples`) plus the fork's `docs\alpha`, `examples` and `qa\tests`.

- **New breakdown by category:** `struct` 12 (6 novel), `builtin` 12 (6 novel), `changed-behavior` 12 (4 novel), `module` 10 (3 novel), `error` 8 (2 novel), `unset` 7 (2 novel), `syntax` 4 (3 novel).
- **Strong differentials:** 16 of the 65 new proofs fail on v2.0.21 at `assert` (valid v2.0 syntax, different result), 8 at `runtime`, and 41 at `load`. Total `assert`-kind proofs rose from 25 to **41**, and `unset`-category proofs rose from 4 to **11**.
- **Full rebuild note:** `python verify.py selftest` passed (`all correct`). `python verify.py rebuild` re-verified all 65 new proofs and 214 of 215 earlier proofs (279 verified, 115 novel in `ledger.json`, 280 files in `proofs`). Pre-existing proof `169_enumwindows_typed_callback.ahk` failed in this non-interactive shell session because `EnumWindows` sees only 2 top-level windows here (Weakness #5 above); re-running `python verify.py rebuild` from an interactive desktop with at least 3 windows restores 280/280. Both `Alpha_Esoteric_Tricks.ahk` and `Alpha40_Tricks.ahk` still exit 0.

### Standout discoveries from batches b12–b15

| Proof | Discovery | Why it matters |
| :-- | :-- | :-- |
| 328 | `CallbackCreate` accepts a typed array class (`Int32[2]`) as a pointer-passed parameter and rejects it as a return type | `docs/alpha/v2.1-alpha.37.md` left this unverified; typed array classes work directly in callback signatures |
| 329 | `&s.nestedStruct` and `&s.numSubclass` return the embedded object itself (with `.Ptr` at its exact byte offset), while `&s.rawInt32` and `&s.ptrField` return a `PropRef` | Distinguishes co-allocated nested object fields from primitive/pointer fields |
| 330 | Assigning `T[N]()` to a `T.Ptr` struct field decays to a pointer while owning reads return the original array and an unowned `At` view over the same bytes reads element 1 as `T` | Reveals the split between managed reference retention and raw pointer dereferencing |
| 336, 337 | `#StructPack` inside a `struct` scopes to that struct without leaking, bare `#StructPack` resets to natural alignment mid-struct, and `DefineProp` accepts per-field `Pack` | Fine-grained packing without polluting later struct definitions |
| 338 | `{Type: Int32, Enumerable: false}` hides a typed struct field from `Props` while keeping its bytes and field access | Private/internal struct fields hidden from reflection |
| 344 | `Struct.Prototype.__New` assigns fields in reverse declaration order (last field first), so in a union the earlier-declared field overwrites the later one | Non-obvious constructor trap with unions and side-effecting typed subclasses |
| 347, 392 | An open typed class prototype's `Base` is writable until instantiated (then `"Property is read-only."`); a struct prototype throws `MethodError` on `.GetOwnPropDesc` directly | Must use `Object.Prototype.GetOwnPropDesc.Call(S.Prototype, name)` for structs |
| 348–350 | `PropRef(obj, name)` is directly constructible (and rejected by `IsSetRef` with `TypeError`), custom `__Ref(name)` intercepts `&obj.prop`, and `&obj[]` produces a `PropRef` for `__Item` | Opens the full `&` reference protocol for custom proxies and signals |
| 351, 352 | A standalone `Wrap() => Inner()` succeeds for pure void functions (`UnsetKind::Blank`) but throws `UnsetError` when `Inner` has a `return expr` branch and falls through (`UnsetKind::Unset`), or when wrapping an unset property | Pinpoints the exact `Blank` vs `Unset` split in fat-arrow tail calls (valid v2.0 syntax, `assert` diff) |
| 356 | Both `++(x?)` and `(x?)++` short-circuit to `unset` without throwing and leave `x` unset | Completes maybe-operator propagation across increment/decrement |
| 357–363 | `Array.Delete/RemoveAt/Get` on empty slots, `Map.Delete` on missing keys, `Any.Prototype.Base`, `InputHook.OnEnd/OnChar`, `GuiFromHwnd/GuiCtrlFromHwnd/MenuFromHandle(0)` all return `unset` in v2.1 mode | Seven strong `assert`-type differentials against v2.0.21 |
| 364–367 | `Array[""]`/`Array[{}]` throw `TypeError` (not `IndexError`), `Array.Has/Delete/InsertAt/RemoveAt` reject `Float`, `Map.Get/Delete` reject `Float`, and `obj.M[1]` throws `PropertyError` (not `TypeError`) | Four strong `assert`-type strictness differentials against v2.0.21 |
| 372, 373 | `#Requires AutoHotkey v2.0` inside a `#Module` (paired with v2.1 in `__Main`) or inside a function body mixes v2.0 compatibility mode (`""` returns, Float Map keys) and v2.1 mode in one file | Enables gradual migration or isolated v2.0 compatibility bridges |
| 379, 380 | Classes and structs can `extends` imported aliases from another module; `Module.__Ref(name)` returns a `VarRef` accepted by `IsSetRef` | Extends module composition and reflection |
| 389, 390 | `ahk_opt Hidden0` overrides `DetectHiddenWindows(true)` for one call, and `ahk_opt Hidden` forwards through `ahk_group` and combines with `RegEx` | Two strong `assert`-type differentials using `A_ScriptHwnd` |

### Rejected attempts and probe-only findings (b12–b15)

Four first attempts were rejected and then verified in `b15`:
- **347** (`run`): an open typed class prototype actually permits rebasing onto an untyped class prototype until it closes; rewritten to verify both the open success and closed `"Property is read-only."` error, and split `GetOwnPropDesc` into 392.
- **354, 355** (`parse`): passing `(1 || u?)`, `(0 && u?)` or `(1 ? 42 : u?)` directly as a call argument inside `Chk(...)` triggers `Unset parameter requires a final "?" or "??".`; assigned to locals first.
- **374** (`run`): originally asserted that a nested function bypassed an outer function's wildcard `#Import`. Debugging revealed an **upstream alpha.40 import-caching bug** instead: when `#Module __Main` has `#Import GlobalM {*}`, a function `WithOuter` has `#Import OuterM {*}` with nested `Inner() => tag`, and *another* function `WithoutOuter` (with no `#Import` and its own `Inner2() => tag`) is defined **after** `WithOuter`, `Inner` resolves `tag` to `GlobalM.tag` instead of `OuterM.tag` because `WithoutOuter` resolves first and caches `tag` in `__Main`'s `mVars`, which `FindVar` checks before `FindImportedVar`. Swapping the definition order makes `WithOuter` return `"outer"`. Proof 374 was rewritten to pin the intended inheritance behavior without triggering the bug.

Additional probe-only findings (not proofs):
- `&o.%k%` (dynamic property name with `&`) is a load-time syntax error.
- `DllCall(cb, Struct.Ptr, unset, ...)` throws `Error: Missing a required parameter.` (unlike `DllCall(cb, Struct, unset, ...)` which auto-creates a default struct, or `"Int*", unset` which passes null).
- Returning a boxed `Int32(n)` from a `CallbackCreate` callback whose return type is `Int32` throws `TypeError: Expected a Number but got an Int32.` (contrasting with `DllCall`, which unboxes `Int32(n)` arguments).
- `WinExist("ahk_opt BogusToken")` returns `0` without throwing (contrary to the note in `docs/alpha/v2.1-alpha.25.md`).
- `RegExMatchInfo()`, `Func()`, `BoundFunc()`, `Closure()` and `Enumerator()` already throw `ValueError: Invalid base.` on v2.0.21, and `DefineProp(o, "a", {Value: 1, Get: ...})` already throws `ValueError` on v2.0.21 (filtered out by `--v20` probing before batching).

## Rebuild command

```
cd research\alpha-discovery
$env:ALPHA_AHK = "<path to the fork's console engine, v2.1-alpha.40 or later>"
$env:V20_AHK = "<path to a stock v2.0 AutoHotkey64.exe>"
python verify.py selftest
python verify.py rebuild
```

`rebuild` re-runs all four gates on every file in `proofs` and rewrites `ledger.json` from scratch. `rejected.json` and the `rejected` folder hold every failed attempt. `probe.py` and the `tmp` folder are exploration scratch and are not part of the verifier.
