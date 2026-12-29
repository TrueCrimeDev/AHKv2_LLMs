# AlphaDiscovery

A ledger of things AutoHotkey v2.1-alpha can do that v2.0 cannot. Each claim is a script of 40 lines or fewer that passes on a v2.1-alpha engine and fails on v2.0.21. `verify.py` runs the checks and is the only program that writes the ledger.

The ledger holds 279 verified claims, 115 of them marked novel (not shown in this site's posts, wiki or examples, or in the fork's release notes, when the claim was written). The `proofs` folder holds 280 scripts. Proof 169 needs three top-level windows and failed in the last full rebuild, which ran in a session without a desktop. All 280 exit 0 on `2.1-alpha.40+Console` when run from a normal desktop session.

Write-up: [AlphaDiscovery: 279 Verified Differences Between v2.1-alpha and v2.0](https://truecrimedev.github.io/AHKv2_LLMs/post.html?slug=alpha-discovery).

## Files

| File | Contents |
| :-- | :-- |
| `REPORT.md` | The full report: targets, setup, results by category, rejected claims, what was never verified, weaknesses in the verifier, and the alpha.40 and deep-dive addenda |
| `CLAIMS.md` | Every verified claim in one table: id, category, source, how it fails on v2.0, the claim |
| `ledger.json` | The same data as written by `verify.py`, with the v2.0 error text and a hash of each proof |
| `proofs/` | One script per claim, named by id |
| `rejected/`, `rejected.json` | Every attempt that failed a gate, with the reason |
| `selftest/` | Three known-good proofs and three canaries, one per gate the verifier must enforce |
| `verify.py` | The verifier |
| `probe.py` | Exploration helper. Runs sections of a scratch file on both engines. Not part of the verifier |
| `Alpha_Esoteric_Tricks.ahk` | 22 short tricks built on the verified claims. Needs alpha.38 |
| `Alpha40_Tricks.ahk` | 9 tricks that depend on alpha.40 fixes |

## A proof

```ahk2
;@claim: Using a Float as a Map key throws TypeError.
;@category: changed-behavior
;@source: posts/alpha35-strict-keys-search-path.md
;@mutate: r = "TypeError" => r = "ok"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
r := "ok"
m := Map()
try m[4.5] := 1
catch TypeError
    r := "TypeError"
Chk(r = "TypeError" && m.Count = 0)
Print("PASS 040")
```

The verifier first checks the format: the header lines are present, the file is 40 lines or fewer, it uses no banned built-in (GUI, input, clipboard, registry, file writes), it contains an `ExitApp(14)` assertion and ends with `Print("PASS id")`. Then it applies four gates:

1. **Parse.** The fork's `check` verb accepts the file.
2. **Run.** Three runs on the alpha engine exit 0, end with the `PASS` line and print identical output.
3. **Mutation.** The text on the `;@mutate` line is swapped in and the script must exit 14. This shows the assertion runs and can fail.
4. **Differential.** The same script, without its `#Requires` line, must not pass on v2.0.21. It can fail at load time, with a runtime error, or on its assertion.

`Print` is a built-in of the +Console fork. The verifier prepends a one-line `Print` for the v2.0 run. On a stock alpha engine add it yourself:

```ahk2
Print(fmt := "", args*) => FileAppend((args.Length ? Format(fmt, args*) : fmt) "`n", "*")
```

## Running

One proof:

```powershell
AutoHotkey64Console.exe /Headless proofs\040_float_map_key.ahk
```

The verifier, from this folder:

```powershell
$env:ALPHA_AHK = "<path to the fork's console engine, v2.1-alpha.40 or later>"
$env:V20_AHK = "<path to a stock v2.0 AutoHotkey64.exe>"
python verify.py selftest
python verify.py rebuild
```

`rebuild` runs all four gates on every file in `proofs` and rewrites `ledger.json`.

## Limits

`REPORT.md` lists these in full. The main ones:

- Every proof ran on the +Console fork only, x64 only. Proofs 323 and 324 depend on fork fixes.
- 192 of the 279 proofs fail on v2.0 at load time, usually on the first alpha-only token. That shows the proof needs alpha. It does not show that the claimed behavior is the thing v2.0 lacks. The 41 proofs that fail on their assertion are the strong ones.
- Novelty was checked by hand with searches. The verifier only requires that a `;@novel-check` line exists.
- `#Requires` is the alpha version each proof was written for, not a tested minimum.
