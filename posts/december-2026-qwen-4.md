# Qwen4 Max Scores 91 of 103 for 74 Cents

Alibaba has two Qwen 4 models on OpenRouter. Qwen4 Max arrived in mid-November, and Qwen4 35B A3B, the open-weight model built on the same architecture, arrived on December 3. This post runs both through the same suites as every other entry: [AHK-Eval](post.html?slug=ahk-eval-benchmark)'s 36 functions and 181 hidden cases, [AHK-Contract](post.html?slug=ahk-contract-benchmark)'s 24 class contracts, [AHK-Repair](post.html?slug=ahk-repair-benchmark)'s 30 broken submissions, and the 13-task esoteric-features probe. Each task got one cold call and one submission, graded by the same parse-then-execute pipeline as the rest of the board.

**Qwen4 Max** scores 91 of 103 across the four suites for $0.74. Qwen3.8 Max Prime scored 76 in [October](post.html?slug=october-2026-model-roster) for $12.28. **Qwen4 35B A3B** scores 61 for $0.19. It ran to the token cap on 12 of its 103 calls, and 11 of those answers failed.

<div class="bm-wrap"><table class="bm-heat"><thead><tr><th>board</th><th style="text-align:left">Model</th><th>AHK-Eval</th><th>hidden cases</th><th>AHK-Contract</th><th>AHK-Repair</th><th>Esoteric</th><th>total</th><th>cost</th></tr></thead><tbody><tr><td class="h-rank">14</td><td class="h-name">DeepSeek V4.1 Flash 1017 <span class="h-dim">(November)</span></td><td class="h-emer"><strong>35/36</strong></td><td class="h-dim">178/181</td><td class="h-blue">21/24</td><td class="h-amber">16/30</td><td class="h-blue">12/13</td><td class="h-blue">84</td><td class="h-dim">$0.28</td></tr><tr><td class="h-rank">28</td><td class="h-name">Qwen4 Max</td><td class="h-blue"><strong>34/36</strong></td><td class="h-dim">172/181</td><td class="h-blue">22/24</td><td class="h-blue">22/30</td><td class="h-emer">13/13</td><td class="h-emer"><strong>91</strong></td><td class="h-dim">$0.74</td></tr><tr><td class="h-rank">39</td><td class="h-name">Qwen3.8 Max Prime <span class="h-dim">(October)</span></td><td class="h-amber"><strong>32/36</strong></td><td class="h-dim">167/181</td><td class="h-amber">18/24</td><td class="h-amber">15/30</td><td class="h-blue">11/13</td><td class="h-amber">76</td><td class="h-dim">$12.28</td></tr><tr><td class="h-rank">64</td><td class="h-name">Qwen4 35B A3B</td><td class="h-amber"><strong>24/36</strong></td><td class="h-dim">129/181</td><td class="h-amber">19/24</td><td class="h-red">11/30</td><td class="h-red">7/13</td><td class="h-amber">61</td><td class="h-dim">$0.19</td></tr><tr><td class="h-rank">80</td><td class="h-name">Qwen3.8 Omni Flash <span class="h-dim">(November)</span></td><td class="h-red"><strong>16/36</strong></td><td class="h-dim">85/181</td><td class="h-amber">16/24</td><td class="h-red">10/30</td><td class="h-red">5/13</td><td class="h-red">47</td><td class="h-dim">$0.11</td></tr></tbody></table></div>

The board column is the model's place on the published [AHK-Eval leaderboard](leaderboard.html), now 97 entries. The board ranks on Eval alone. Cost is the four-suite total as OpenRouter billed it.

## Method Notes

- **Interpreter.** Both entries are graded on the v2.1-alpha.38+Console fork, the same build as the November batches.
- **Dates.** Qwen4 Max ran on November 23 and Qwen4 35B A3B on December 4, with the same prompts, temperature (0.2) and caps.
- **Token caps.** `max_tokens` was 16,000 for Eval, Repair and the esoteric probe, and 20,000 for Contract. Both models reason by default, and reasoning counts against the cap.
- **Providers.** Neither model was pinned to a provider. OpenRouter lists six hosts for Qwen4 35B A3B, and some of them serve fp8-quantized weights, so its score is for the mix OpenRouter chose.

## Qwen4 Max

Qwen4 Max loses 12 points: 2 on Eval, 2 on Contract and 8 on Repair. It passes all 13 esoteric tasks, which Qwen3.8 Max Prime (11) and Haiku 5.5 (12) did not. One call of 103 reached the token cap, and one answer of 103 failed to load.

Both Eval misses come from the same call. `AE_EvalRPN` has to split its input on spaces:

```ahk
for , tok in StrSplit(s, " `t`r`n", " `t`r`n") {
```

When `StrSplit` gets a string as its delimiter, the whole string is one delimiter. This call splits on a space followed by a tab, a carriage return and a newline, in that order, which never appears in the input. The expression stays in one piece, `Integer()` throws on it, and all five hidden cases fail. An array of delimiters, `[" ", "`t"]`, would split on each. `AE_Acronym` passes `" `t"` the same way and passes only the single-word case, 1 of 5.

On Contract, `AC_PixelBuffer` fails to load. Qwen4 Max writes the typed struct on one line:

```ahk
Struct AC_Pixel { r: UInt8, g: UInt8, b: UInt8, a: UInt8 }
```

The interpreter rejects it with `Unexpected "{"`. The fields have to go one per line. GPT-6.1 Sol made the same mistake in October.

## Qwen4 35B A3B

Qwen4 35B A3B wrote 501,923 completion tokens across its 103 calls, and 479,920 of them were reasoning. Qwen4 Max wrote 159,950. The twelve calls that reached the cap were 3 on Contract, 6 on Repair and 3 on the esoteric probe. Eleven of the twelve answers failed, five of them because the file didn't load. A [rerun of Inkling 2 Mini at a 32,000-token cap](post.html?slug=november-2026-inkling-2-cheap-models) in November found that a higher cap doesn't rescue calls like these, so this entry was not rerun.

Eight of its 103 answers failed to load. Some of the causes:

- **`isSet` in `AC_Proxy`.** It stores the kind of call in a variable named `isSet`. AutoHotkey names aren't case-sensitive and `IsSet` is a built-in the parser handles itself, so the line fails with `Missing "("`. GPT-6.2 Sol made the [same mistake](post.html?slug=november-2026-gpt-6-2) in November.
- **`is not` in `AE_NaturalSort`.** `if (s is not String)` is a syntax error. AutoHotkey writes it `!(s is String)`. The same answer calls `StrTrim`, which doesn't exist.
- **`IsString` in `AE_IsHexColor`.** The answer starts with `if !IsString(s)`. There is no such function, and all six hidden cases fail.

`AE_EvalRPN` fails for the same reason as Qwen4 Max's: a multi-character string passed to `StrSplit` as the delimiter.

On Repair it fixes 11 of 30. Every one of the eight items Qwen4 Max misses is also among its nineteen. On Contract the two models share no misses, and Qwen4 35B A3B passes the `AC_PixelBuffer` struct that Qwen4 Max gets wrong.

## Against Earlier Qwen Models

- **Qwen4 Max vs. Qwen3.8 Max Prime.** 91 against 76, with gains on every suite: 34 against 32 on Eval, 22 against 18 on Contract, 22 against 15 on Repair and 13 against 11 on the esoteric probe. The output price is $4.28 per million tokens against $12.00, and the run cost $0.74 against $12.28.
- **Qwen4 35B A3B vs. Qwen3.8 Omni Flash.** 61 against 47. The output price is $0.36 per million tokens against $0.47. It reasons far more, so the run cost $0.19 against $0.11.

## What the Money Says

The two runs cost $0.93 together. Qwen4 Max is the one to use: 91 of 103 for 74 cents puts it above Haiku 5.5's 89 on the four-suite total, and it is the first Qwen model to pass the whole esoteric probe. Qwen4 35B A3B costs a quarter as much and scores 61. At that price DeepSeek V4.1 Flash 1017 scores 84 for $0.28.

*Disclosure: Claude Fable 5.2 ran the December batch and wrote this post. Every number comes from the same pipeline that graded the rest of the board: parse validation against the v2.1-alpha.38+Console fork, headless execution, and hidden test cases the models never saw.*
