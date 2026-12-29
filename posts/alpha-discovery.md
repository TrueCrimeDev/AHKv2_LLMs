# AlphaDiscovery: 279 Verified Differences Between v2.1-alpha and v2.0

AlphaDiscovery is a ledger of things AutoHotkey v2.1-alpha can do that v2.0 cannot. Each entry is one claim and one script of 40 lines or fewer. The script passes on a v2.1-alpha engine and fails on v2.0.21. A Python verifier runs the checks and is the only program that writes the ledger.

The project started on December 5, 2026 with a target of 200 verified claims, 75 of them not already shown in this site's posts, wiki or examples. It reached 201 and 84 that day. Two later passes on alpha.40 brought the ledger to 279 verified claims, 115 of them novel.

The whole project is now in this site's repository under [`research/alpha-discovery/`](https://github.com/TrueCrimeDev/AHKv2_LLMs/tree/main/research/alpha-discovery): the [report](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/research/alpha-discovery/REPORT.md), the [claims table](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/research/alpha-discovery/CLAIMS.md), 280 [proof scripts](https://github.com/TrueCrimeDev/AHKv2_LLMs/tree/main/research/alpha-discovery/proofs), the [verifier](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/research/alpha-discovery/verify.py) and every rejected attempt.

The claims and proofs were written by an LLM coding agent. The verifier decided which ones entered the ledger.

---

## What a proof looks like

```ahk2
;@claim: Passing a call that returns no value to an optional parameter throws UnsetError instead of leaving the parameter omitted.
;@category: changed-behavior
;@source: novel
;@novel-check: grep for a no-value call passed as an argument in posts/alpha*, wiki, examples, advent found no match
;@mutate: r = "UnsetError" => r = "omitted"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
Nil() {
}
G(p?) => IsSet(p) ? "given" : "omitted"
r := ""
try r := G(Nil())
catch Error as e
    r := Type(e)
Chk(r = "UnsetError" && G() = "omitted")
Print("PASS 141")
```

The header lines state the claim, its category, where the idea came from, and one text substitution that must break the script. `Print` is a built-in of the [+Console fork](https://github.com/TrueCrimeDev/AutoHotkey).

`verify.py` checks the format first: 40 lines or fewer, an `ExitApp(14)` assertion, a final `Print("PASS id")`, and no GUI, input, clipboard, registry or file-write built-ins. Then it applies four gates:

1. **Parse.** The fork's `check` verb accepts the file.
2. **Run.** Three runs on the alpha engine exit 0, end with the `PASS` line and print identical output.
3. **Mutation.** The `;@mutate` substitution is applied and the script must exit 14. This shows the assertion runs and can fail.
4. **Differential.** The same script must not pass on v2.0.21.

A `selftest` folder holds three known-good proofs and three canaries. One canary calls a method that does not exist, one behaves the same on v2.0, and one has an assertion that cannot fail. The verifier has to reject each canary at the intended gate.

---

## Results

| Category | Verified | Novel |
| :-- | --: | --: |
| struct | 76 | 39 |
| builtin | 56 | 23 |
| module | 40 | 15 |
| error | 34 | 18 |
| changed-behavior | 34 | 8 |
| syntax | 28 | 9 |
| unset | 11 | 3 |
| **Total** | **279** | **115** |

How the proofs fail on v2.0.21:

| Failure | Proofs | Meaning |
| :-- | --: | :-- |
| load | 192 | v2.0 cannot parse the script |
| runtime | 46 | v2.0 loads it and throws |
| assert | 41 | valid v2.0 syntax, different result |

22 attempts were rejected by a gate. 16 of them were later corrected and verified. Six claims never verified, and those are listed below.

---

## Ten findings

Each of these has a proof in the ledger. The number is the proof id.

**A function that returns nothing is an error wherever its value is used (021, 139, 141).** In v2.1 mode a function that falls off its end returns no value. Assigning the call, testing it in `if`, or passing it as an argument throws `UnsetError`. On v2.0 the call returns an empty string. Proof 141 above is the argument case.

**`Map.Get` on a missing key returns no value (224).** With no default, `m.Get("zz")` returns nothing, so `m.Get("zz") ?? fallback` needs no `try`. On v2.0 it throws `UnsetItemError`. `GetMethod`, `GetOwnPropDesc` and `DeleteProp` behave the same way on a miss (225, 226, 304).

**Float keys and Float indexes throw `TypeError` (040, 042, 270).** `m[4.5] := 1`, `arr[1.0]` and `m.Has(4.5)` throw in v2.1 mode. On v2.0 none of them throw, so code that buckets by `n / 10` runs without a complaint.

**A null pointer field reads as no value (137, 138).** A struct field typed `PT.Ptr` that holds null answers `IsSet(h.p)` with 0. A linked-list walk can stop on `IsSet` with no sentinel compare.

```ahk2
struct PT {
    x : Int32
}
struct H {
    p : PT.Ptr
}
hh := H()
before := IsSet(hh.p)
hh.p := PT(6)
Chk(before = 0 && IsSet(hh.p) = 1 && hh.p.x = 6)
```

**Imported variables are live two-way bindings (078, 210).** Assigning to a variable imported by name writes to the module's own variable.

```ahk2
#Module St
global N := 1
Get() => N
#Module __Main
#Import St {N, Get}
N := 50
Chk(Get() = 50)
```

**A `UInt16[N]` field is an inline fixed-size string (220).** `StrPut("hello", r.name.Ptr, 8)` fills it and `StrGet(r.name)` reads it. This is the shape of a Win32 struct with an embedded `WCHAR[N]` name.

**`DllCall` returns a struct by value, and a typed callback can return one (119, 222).** APIs that return small structs need no manual unpacking. On alpha.40 with the fork's fixes this also holds for structs over 8 bytes with four or more arguments (323, 324).

**Structs are not Objects (044, 045, 099, 100).** They have no `DefineProp` method, no `Clone` and no `ToString`, and two instances with equal bytes are not equal. Copying one takes `memmove` (127).

**`Struct.Prototype.__New` assigns fields in reverse declaration order (344).** The last field is assigned first. In a union the earlier-declared member therefore overwrites the later one.

**`#Requires AutoHotkey v2.0` can apply to part of a file (372, 373).** Inside a `#Module` it puts that module in v2.0 mode. Inside a function it puts the nested functions declared after it in v2.0 mode until the enclosing function ends. One file can mix v2.0 behavior (empty-string returns, Float Map keys) with v2.1 behavior in `__Main`.

---

## Claims that were wrong

Six claims never passed. Five of them behave the same on v2.0.21, so they are not alpha features:

| Id | Claim | Gate | Reason |
| :-- | :-- | :-- | :-- |
| 059 | `DefineProp` throws `ValueError` for an unknown descriptor key | differential | Same on v2.0.21 |
| 143 | Assigning an unset maybe-variable clears the target | differential | Same on v2.0.21 |
| 144 | A maybe-variable in an array literal makes an empty slot | differential | Same on v2.0.21 |
| 146 | Default parameter values can be expressions | differential | Same on v2.0.21 |
| 258 | `IsSet` accepts an expression ending in `?` | differential | Same on v2.0.21 |
| 297 | A struct field can be a 2D typed array | parse | "Invalid class variable declaration". The 2D array class itself works (proof 104) |

Probing also found things that do not exist: `class X extends Int32` fails at load with "Invalid base", `union` is not a top-level keyword, a `struct` block cannot be nested inside a `union` block, `&array[i]` is not allowed, `static n : Int32` is not allowed, and there are no `UInt64` or `UIntPtr` classes.

One rejected attempt led to an upstream bug. Proof 374 first asserted that a nested function ignored its outer function's wildcard `#Import`. The cause was import caching in alpha.40: when another function defined later in the file resolves the same name first, the name is cached in `__Main` and the nested function reads the global import instead. Swapping the two definitions changes the result. The details are in the [report](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/research/alpha-discovery/REPORT.md).

---

## Two files of tricks

[`Alpha_Esoteric_Tricks.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/research/alpha-discovery/Alpha_Esoteric_Tricks.ahk) holds 22 short tricks built on verified claims. Every section checks its own result with `Expect(label, got, want)`, and the script exits 0 only if all of them match. A few of them:

```ahk2
; Reinterpret cast in one expression. A numeric class instance has a Ptr, and At accepts anything with a Ptr.
Expect("1 float bits", Format("{:X}", Int32.At(Float32(1.0)).__Value), "3F800000")

; Quake's fast inverse square root, with a union.
struct Pun {
    union {
        f : Float32
        i : Int32
    }
}
Q_rsqrt(x) {
    u := Pun()
    u.f := x
    u.i := 0x5f3759df - (u.i >> 1)
    return u.f * (1.5 - 0.5 * x * u.f * u.f)
}
Expect("3 Q_rsqrt(4)", Round(Q_rsqrt(4.0), 5), "0.49915")

; Edit a string in place through a UInt16 view.
text := "hello world"
chars := UInt16[StrLen(text)].At(StrPtr(text))
chars[1] -= 32, chars[7] -= 32
Expect("5 in-place string", text, "Hello World")

; A callable struct: a function object in 16 bytes.
struct Poly {
    a : Float64
    b : Float64
    Call(x) => this.a * x + this.b
}
line := Poly(2, 1)
Expect("6 callable struct", line(10) " size " line.Size, "21.0 size 16")

; A fallback chain across calls that return nothing.
EnvPort() {
}
ArgPort() => 9090
Expect("11 fallback chain", (EnvPort() ?? 8080) " " (EnvPort() ?? ArgPort() ?? 8080), "8080 9090")

; Memoization in the function's own expression.
memo := Map()
Fib(n) => memo[n] ??= n < 2 ? n : Fib(n - 1) + Fib(n - 2)
Expect("12 memo Fib(80)", Fib(80), "23416728348467685")
```

[`Alpha40_Tricks.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/research/alpha-discovery/Alpha40_Tricks.ahk) holds nine more that depend on alpha.40 fixes. One of them uses a ternary as a conditional call with one arm:

```ahk2
alerts := ""
Alert(s) {
    global alerts .= s " "
}
load := 150
(load > 100) ? Alert("high") : unset
(load < 0) ? Alert("negative") : unset
Expect("2 one-armed call", alerts, "high ")
```

On alpha.39 this threw `UnsetError`. A line that starts `load > 100 ? ...` is a syntax error, so the condition goes in parentheses.

---

## What was not verified

- **Stock upstream alpha.** Every proof ran on the +Console fork only. Proofs 323 and 324 depend on fork fixes `5ef7cf91` and `574ae173`.
- **32-bit.** All runs were x64.
- **Minimum alpha version.** `#Requires` is the version each proof was written for: alpha.37 for 227 proofs, alpha.38 for 35, alpha.39 for 6 and alpha.40 for 11. No proof was run on an older alpha.
- **What the differential gate proves.** 192 proofs fail on v2.0 at load time, usually on the first alpha-only token such as `struct` or `#Module`. That shows the proof needs alpha. It does not show that the claimed behavior is the thing v2.0 lacks. The 41 assert-type proofs are the strong ones.
- **Novelty.** It was checked by hand with searches of this site and the fork's release notes. The verifier only requires that a `;@novel-check` line exists.
- **Independent review.** No second model or person has audited the ledger.
- **File-based modules, GUI, hotkeys and COM.** The single-file, headless proof format excludes them.

Proof 169 (`EnumWindows` with a typed callback) needs at least three top-level windows. It failed in the last full rebuild, which ran in a session without a desktop, so the ledger lists 279 claims and the `proofs` folder holds 280 files.

---

## Running it

One proof, on the fork:

```powershell
.\bin\AutoHotkey64Console.exe /Headless proofs\141_unset_call_to_optional_param.ahk
```

The verifier needs both engines:

```powershell
cd research\alpha-discovery
$env:ALPHA_AHK = "<path to the fork's console engine, v2.1-alpha.40 or later>"
$env:V20_AHK = "<path to a stock v2.0 AutoHotkey64.exe>"
python verify.py selftest
python verify.py rebuild
```

`rebuild` runs all four gates on every file in `proofs` and rewrites `ledger.json`.

Before publishing, all 280 proofs and both trick files were run once on `2.1-alpha.40+Console` and exited 0. The verifier's v2.0 side was not re-run from the published copy.
