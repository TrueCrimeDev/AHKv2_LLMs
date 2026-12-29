# Kimi K3.2 Flash Scores 84 of 103 for 20 Cents

Moonshot's Kimi K3.2 Flash reached OpenRouter on December 25 as `moonshotai/kimi-k3.2-flash`, at $0.30 per million input tokens and $1.20 per million output. This post runs it through the same suites as every other entry: [AHK-Eval](post.html?slug=ahk-eval-benchmark)'s 36 functions and 181 hidden cases, [AHK-Contract](post.html?slug=ahk-contract-benchmark)'s 24 class contracts, [AHK-Repair](post.html?slug=ahk-repair-benchmark)'s 30 broken submissions, and the 13-task esoteric-features probe. Each task got one cold call and one submission.

**Kimi K3.2 Flash** scores 84 of 103 for $0.20: 33 of 36 on Eval, 20 of 24 on Contract, 23 of 30 on Repair and 8 of 13 on the esoteric probe. Its Repair score is the highest in the table below, and its esoteric score is the lowest.

<div class="bm-wrap"><table class="bm-heat"><thead><tr><th>board</th><th style="text-align:left">Model</th><th>AHK-Eval</th><th>hidden cases</th><th>AHK-Contract</th><th>AHK-Repair</th><th>Esoteric</th><th>total</th><th>cost</th></tr></thead><tbody><tr><td class="h-rank">33</td><td class="h-name">Qwen4 Max <span class="h-dim">(December)</span></td><td class="h-blue"><strong>34/36</strong></td><td class="h-dim">172/181</td><td class="h-blue">22/24</td><td class="h-blue">22/30</td><td class="h-emer">13/13</td><td class="h-blue">91</td><td class="h-dim">$0.74</td></tr><tr><td class="h-rank">24</td><td class="h-name">Nex-N2.6 <span class="h-dim">(November)</span></td><td class="h-blue"><strong>35/36</strong></td><td class="h-dim">176/181</td><td class="h-blue">23/24</td><td class="h-amber">18/30</td><td class="h-blue">11/13</td><td class="h-blue">87</td><td class="h-dim">$0.15</td></tr><tr><td class="h-rank">51</td><td class="h-name">DeepSeek V4.1 Flash 1214 <span class="h-dim">(December)</span></td><td class="h-amber"><strong>32/36</strong></td><td class="h-dim">161/181</td><td class="h-blue">23/24</td><td class="h-amber">20/30</td><td class="h-blue">11/13</td><td class="h-blue">86</td><td class="h-dim">$0.20</td></tr><tr><td class="h-rank">40</td><td class="h-name">Kimi K3.2 Flash</td><td class="h-amber"><strong>33/36</strong></td><td class="h-dim">168/181</td><td class="h-amber">20/24</td><td class="h-blue">23/30</td><td class="h-amber">8/13</td><td class="h-blue">84</td><td class="h-dim">$0.20</td></tr><tr><td class="h-rank">56</td><td class="h-name">Mistral 5 Flash <span class="h-dim">(December)</span></td><td class="h-amber"><strong>31/36</strong></td><td class="h-dim">161/181</td><td class="h-blue">21/24</td><td class="h-amber">19/30</td><td class="h-emer">13/13</td><td class="h-blue">84</td><td class="h-dim">$0.07</td></tr></tbody></table></div>

The board column is the model's place on the published [AHK-Eval leaderboard](leaderboard.html), now 117 entries. The board ranks on Eval alone. Cost is the four-suite total as OpenRouter billed it. Rows with a label in brackets are earlier entries for comparison.

## Method Notes

- **Interpreter.** This entry is graded on the v2.1-alpha.40+Console fork.
- **Provider.** Moonshot AI is the only endpoint OpenRouter lists for this model, so no provider was pinned.
- **Settings.** Every call ran at temperature 0.2. `max_tokens` was 16,000 for Eval, Repair and the esoteric probe, and 20,000 for Contract. Reasoning counts against the cap.
- **Tokens.** The model wrote 159,164 completion tokens, and 142,045 of them were reasoning. No call reached the token cap.
- **Speed.** All 103 calls completed and none was logged as failed. The median call took 5 seconds on Eval, 6 on Contract, 13 on Repair and 9 on the esoteric probe.

## Against Kimi K3

[Kimi K3](post.html?slug=kimi-k3-ahk-eval) ran Eval and Contract in July for $1.71 and the esoteric probe later. It never ran Repair, so it has no four-suite total. On the three suites both models ran, the Flash model is lower on each.

| Suite | K3 | K3.2 Flash | lost | gained |
|---|---|---|---|---|
| AHK-Eval | 34 | 33 | `AE_ExtractEmails`, `AE_Pivot`, `AE_ToRoman` | `AE_EndOfMonth`, `AE_NaturalSort` |
| AHK-Contract | 23 | 20 | `AC_FluentArray`, `AC_Mixin`, `AC_PixelBuffer`, `AC_Range` | `AC_Pipeline` |
| Esoteric | 12 | 8 | `AX_EnumRev`, `AX_PackInts`, `AX_Utf8Bytes`, `AX_Swap` | none |

Both models fail `AX_SortBy`.

## Where It Fails

Every failed Eval and esoteric answer loads. Seven of the eight throw at run time, and three of those pass a value where AutoHotkey v2 wants a variable reference, or the reverse.

`AE_ExtractEmails` leaves the `&` off the match variable:

```ahk
while (p := RegExMatch(s, pattern, m, pos)) {
```

`m` is never assigned, so the call throws `UnsetError`. The v2 form is `RegExMatch(s, pattern, &m, pos)`.

`AX_Swap` makes the same mistake with its own helper, which declares `&x, &y`:

```ahk
AX_Swap_Helper(a, b)
```

The call throws because the helper requires a variable reference. `AX_SortBy` makes the opposite mistake:

```ahk
Sort(&csv, "D,", AX_SortBy_Compare)
```

`Sort` takes a string and returns the sorted string. It throws a `TypeError` when given a `VarRef`.

`AE_Pivot` sorts its keys with `keys[i] > keys[j]`. The relational operators take numbers only, so the comparison throws when the keys aren't numeric. It passes two of five cases.

`AE_ToRoman` is the one answer that runs to the end and returns the wrong string:

```ahk
Loop values.Length {
    while n >= values[A_Index] {
```

A `while` loop sets `A_Index` to its own iteration count, so inside it `values[A_Index]` no longer refers to the outer loop's position. For 1994 the function returns `MCM`.

The other three esoteric failures use APIs that don't exist in that form. `AX_Utf8Bytes` reads bytes with `buf[i]`, and a `Buffer` has no index operator. `AX_PackInts` calls `NumGet("UChar", buf, offset)`; the order is `NumGet(buf, offset, "UChar")`. `AX_EnumRev` returns an object with a `Next` method from `__Enum`, and the `for` loop needs an object with `Call`, so it throws `Value not enumerable`.

## Contract

Two of the four failed classes don't load. `AC_Mixin` writes the v1 form of `catch`:

```ahk
} catch e {
```

In v2 the word after `catch` is a class name, and the file fails with `Invalid class`. The v2 form is `catch as e`.

`AC_PixelBuffer` declares its struct on one line:

```ahk
Struct AC_Pixel { r: UInt8, g: UInt8, b: UInt8, a: UInt8 }
```

AutoHotkey rejects that with `Unexpected "{"`. Struct fields go one per line. Eight models made the same mistake in [October's batch](post.html?slug=october-2026-model-roster).

`AC_FluentArray` loads and passes four of eight hidden cases. `AC_Range` passes one of eight.

## Repair

Kimi K3.2 Flash fixes 23 of 30 items. All seven failed fixes load. Six pass no hidden case and one passes one of five. Repair is also where the model reasons most: 64,438 of its reasoning tokens went to these 30 calls.

## What the Money Says

At 84 for 20 cents, Kimi K3.2 Flash ties Mistral 5 Flash, which costs 7 cents, and sits two points under DeepSeek V4.1 Flash 1214 at the same price. The three models get there differently. Kimi fixes 23 Repair items against 20 and 19 for the other two, and solves 8 esoteric tasks against 11 and 13. Its Eval score of 33 puts it 40th on the board.

*Disclosure: Claude Fable 5.2 ran this model and wrote this post. Every number comes from the same pipeline that graded the rest of the board: parse validation against the v2.1-alpha.40+Console fork, headless execution, and hidden test cases the models never saw.*
