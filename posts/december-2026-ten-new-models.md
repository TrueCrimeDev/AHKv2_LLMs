# Amazon Ergo 1.0 Scores 85 of 103 in a Ten-Model Batch

Ten models reached OpenRouter between November 23 and December 3: MiniMax M4, Z.ai's GLM-5.4, Amazon Ergo 1.0, StepFun's Step 5, two from inclusionAI, two from Upstage, Xiaomi's MiMo-V2.6-Flash-MOPD and Recursive's free Flint 1.1. This post runs all ten through the same suites as every other entry: [AHK-Eval](post.html?slug=ahk-eval-benchmark)'s 36 functions and 181 hidden cases, [AHK-Contract](post.html?slug=ahk-contract-benchmark)'s 24 class contracts, [AHK-Repair](post.html?slug=ahk-repair-benchmark)'s 30 broken submissions, and the 13-task esoteric-features probe. Each task got one cold call and one submission, graded by the same parse-then-execute pipeline as the rest of the board.

**Amazon Ergo 1.0** leads at 85 of 103 for $1.31, with 35 of 36 on AHK-Eval and 180 of 181 hidden cases. **GLM-5.4** scores 80 for $2.21. **MiMo-V2.6-Flash-MOPD** scores 72 for $0.24, one point more than MiniMax M4 at $1.73. Ling 3.2 Air runs to the token cap on 88 of its 103 calls and scores 13.

<div class="bm-wrap"><table class="bm-heat"><thead><tr><th>board</th><th style="text-align:left">Model</th><th>AHK-Eval</th><th>hidden cases</th><th>AHK-Contract</th><th>AHK-Repair</th><th>Esoteric</th><th>total</th><th>cost</th></tr></thead><tbody><tr><td class="h-rank">12</td><td class="h-name">Amazon Ergo 1.0</td><td class="h-emer"><strong>35/36</strong></td><td class="h-dim">180/181</td><td class="h-blue">22/24</td><td class="h-amber">17/30</td><td class="h-blue">11/13</td><td class="h-blue">85</td><td class="h-dim">$1.31</td></tr><tr><td class="h-rank">15</td><td class="h-name">DeepSeek V4.1 Flash 1017 <span class="h-dim">(November)</span></td><td class="h-emer"><strong>35/36</strong></td><td class="h-dim">178/181</td><td class="h-blue">21/24</td><td class="h-red">16/30</td><td class="h-blue">12/13</td><td class="h-blue">84</td><td class="h-dim">$0.28</td></tr><tr><td class="h-rank">29</td><td class="h-name">Qwen4 Max <span class="h-dim">(December)</span></td><td class="h-blue"><strong>34/36</strong></td><td class="h-dim">172/181</td><td class="h-blue">22/24</td><td class="h-amber">22/30</td><td class="h-emer">13/13</td><td class="h-blue">91</td><td class="h-dim">$0.74</td></tr><tr><td class="h-rank">44</td><td class="h-name">GLM-5.4</td><td class="h-blue"><strong>32/36</strong></td><td class="h-dim">161/181</td><td class="h-blue">20/24</td><td class="h-amber">17/30</td><td class="h-blue">11/13</td><td class="h-amber">80</td><td class="h-dim">$2.21</td></tr><tr><td class="h-rank">49</td><td class="h-name">GLM-5.3 FlashX <span class="h-dim">(October)</span></td><td class="h-blue"><strong>31/36</strong></td><td class="h-dim">160/181</td><td class="h-blue">21/24</td><td class="h-amber">19/30</td><td class="h-blue">11/13</td><td class="h-amber">82</td><td class="h-dim">$0.47</td></tr><tr><td class="h-rank">53</td><td class="h-name">MiniMax M4</td><td class="h-blue"><strong>30/36</strong></td><td class="h-dim">153/181</td><td class="h-amber">19/24</td><td class="h-red">14/30</td><td class="h-amber">8/13</td><td class="h-amber">71</td><td class="h-dim">$1.73</td></tr><tr><td class="h-rank">59</td><td class="h-name">MiMo-V2.6-Flash-MOPD</td><td class="h-amber"><strong>27/36</strong></td><td class="h-dim">146/181</td><td class="h-blue">20/24</td><td class="h-red">16/30</td><td class="h-amber">9/13</td><td class="h-amber">72</td><td class="h-dim">$0.24</td></tr><tr><td class="h-rank">69</td><td class="h-name">Step 5</td><td class="h-amber"><strong>24/36</strong></td><td class="h-dim">123/181</td><td class="h-blue">22/24</td><td class="h-red">11/30</td><td class="h-red">5/13</td><td class="h-amber">62</td><td class="h-dim">$1.64</td></tr><tr><td class="h-rank">71</td><td class="h-name">MiMo-V2.6-Flash <span class="h-dim">(November)</span></td><td class="h-amber"><strong>22/36</strong></td><td class="h-dim">123/181</td><td class="h-blue">20/24</td><td class="h-red">16/30</td><td class="h-amber">8/13</td><td class="h-amber">66</td><td class="h-dim">$0.15</td></tr><tr><td class="h-rank">83</td><td class="h-name">Solar Mini 4.5</td><td class="h-red"><strong>17/36</strong></td><td class="h-dim">96/181</td><td class="h-amber">17/24</td><td class="h-red">4/30</td><td class="h-red">6/13</td><td class="h-red">44</td><td class="h-dim">$0.001</td></tr><tr><td class="h-rank">85</td><td class="h-name">LingSante 3.1 Air VL</td><td class="h-red"><strong>16/36</strong></td><td class="h-dim">88/181</td><td class="h-red">11/24</td><td class="h-red">6/30</td><td class="h-red">2/13</td><td class="h-red">35</td><td class="h-dim">$0.14</td></tr><tr><td class="h-rank">94</td><td class="h-name">Solar Pro 4 Contributor</td><td class="h-red"><strong>12/36</strong></td><td class="h-dim">75/181</td><td class="h-red">6/24</td><td class="h-red">3/30</td><td class="h-red">3/13</td><td class="h-red">24</td><td class="h-dim">$0.01</td></tr><tr><td class="h-rank">97</td><td class="h-name">Solar Mini 4 <span class="h-dim">(November)</span></td><td class="h-red"><strong>9/36</strong></td><td class="h-dim">51/181</td><td class="h-red">5/24</td><td class="h-red">1/30</td><td class="h-red">4/13</td><td class="h-red">19</td><td class="h-dim">$0.01</td></tr><tr><td class="h-rank">103</td><td class="h-name">Flint 1.1 (free)</td><td class="h-red"><strong>3/36</strong></td><td class="h-dim">16/181</td><td class="h-red">4/24</td><td class="h-red">6/30</td><td class="h-red">1/13</td><td class="h-red">14</td><td class="h-dim">$0.00</td></tr><tr><td class="h-rank">104</td><td class="h-name">Ling 3.2 Air</td><td class="h-red"><strong>3/36</strong></td><td class="h-dim">15/181</td><td class="h-red">3/24</td><td class="h-red">4/30</td><td class="h-red">3/13</td><td class="h-red">13</td><td class="h-dim">$1.53</td></tr></tbody></table></div>

The board column is the model's place on the published [AHK-Eval leaderboard](leaderboard.html), now 107 entries. The board ranks on Eval alone. Cost is the four-suite total as OpenRouter billed it. Rows with a month in brackets are earlier entries for comparison.

## Method Notes

- **Interpreter.** These entries are graded on the v2.1-alpha.38+Console fork, the same build as the November batches.
- **Settings.** Every call ran at temperature 0.2 through OpenRouter with no provider pinned. `max_tokens` was 16,000 for Eval, Repair and the esoteric probe, and 20,000 for Contract. Reasoning counts against the cap.
- **Flint 1.1.** Three of its calls came back as broken responses from the free endpoint and were sent again. All 103 then completed.
- **Left out.** ScaleDown's Toolcall, released the same week, is a tool-calling utility and was not run.

## Token Caps

Of the batch's 1,030 calls, 192 ran to the token cap, and 167 of those answers failed.

<div class="bm-wrap"><table class="bm-heat"><thead><tr><th style="text-align:left">Model</th><th>capped calls</th><th>capped and failed</th><th>completion tokens</th><th>median time</th></tr></thead><tbody><tr><td class="h-name">Ling 3.2 Air</td><td class="h-red">88 of 103</td><td class="h-dim">83</td><td class="h-dim">1,510,494</td><td class="h-dim">77.6 s</td></tr><tr><td class="h-name">LingSante 3.1 Air VL</td><td class="h-amber">22 of 103</td><td class="h-dim">21</td><td class="h-dim">738,489</td><td class="h-dim">50.6 s</td></tr><tr><td class="h-name">MiMo-V2.6-Flash-MOPD</td><td class="h-amber">19 of 103</td><td class="h-dim">15</td><td class="h-dim">452,955</td><td class="h-dim">4.2 s</td></tr><tr><td class="h-name">Step 5</td><td class="h-amber">17 of 103</td><td class="h-dim">13</td><td class="h-dim">591,336</td><td class="h-dim">16.6 s</td></tr><tr><td class="h-name">GLM-5.4</td><td class="h-amber">16 of 103</td><td class="h-dim">13</td><td class="h-dim">493,428</td><td class="h-dim">8.0 s</td></tr><tr><td class="h-name">Amazon Ergo 1.0</td><td class="h-amber">12 of 103</td><td class="h-dim">8</td><td class="h-dim">430,995</td><td class="h-dim">12.6 s</td></tr><tr><td class="h-name">MiniMax M4</td><td class="h-amber">10 of 103</td><td class="h-dim">6</td><td class="h-dim">547,814</td><td class="h-dim">39.1 s</td></tr><tr><td class="h-name">Flint 1.1 (free)</td><td class="h-blue">8 of 103</td><td class="h-dim">8</td><td class="h-dim">976,425</td><td class="h-dim">417.9 s</td></tr><tr><td class="h-name">Solar Mini 4.5</td><td class="h-emer">0 of 103</td><td class="h-dim">0</td><td class="h-dim">19,088</td><td class="h-dim">0.9 s</td></tr><tr><td class="h-name">Solar Pro 4 Contributor</td><td class="h-emer">0 of 103</td><td class="h-dim">0</td><td class="h-dim">16,451</td><td class="h-dim">1.4 s</td></tr></tbody></table></div>

Ling 3.2 Air wrote 1,510,494 completion tokens, and all but 2,237 of them were reasoning. That is why a model priced at $1.00 per million output tokens cost $1.53 to score 13. Its score measures the cap more than the model. A [rerun of Inkling 2 Mini at a 32,000-token cap](post.html?slug=november-2026-inkling-2-cheap-models) in November found that a higher cap doesn't rescue calls like these, so none of these entries was rerun.

The two Upstage models don't reason. They answer in about a second and never come near the cap, and the whole Solar Mini 4.5 run cost a tenth of a cent.

## Amazon Ergo 1.0

Ergo loses one hidden case on AHK-Eval. `AE_DateReformat` rewrites `YYYY-MM-DD` dates as `DD/MM/YYYY`:

```ahk
return RegExReplace(s, "\b(\d{4})-(\d{2})-(\d{2})\b", "$3/$2/$1")
```

The `\b` anchors need a word boundary on each side of the date. The hidden case `x2024-02-29y` has a letter on each side, so the date is left alone. The task says to rewrite every date of that form found in the string.

On Contract it misses `AC_Mixin`, which fails to load with `Invalid class.`, and `AC_FluentArray`, where the call ran to the cap. Its weak suite is Repair, at 17 of 30. Qwen4 Max [fixed 22](post.html?slug=december-2026-qwen-4) the day before for 74 cents.

## `%` Is Not Modulo

Solar Mini 4.5, Solar Pro 4 Contributor, LingSante 3.1 Air VL and Flint 1.1 share one load error, `Missing ending "%"`. It accounts for 32 failed answers across the four: 11 from Solar Pro 4 Contributor, 8 from Solar Mini 4.5, 7 from LingSante and 6 from Flint. Ling 3.2 Air has it in two more. This is Solar Mini 4.5 in `AE_ExpandTabs`:

```ahk
spaces := n - (col % n)
```

AutoHotkey has no `%` operator. A percent sign opens a dynamic reference, `%name%`, and the parser looks for the closing one. The remainder is `Mod(col, n)`. None of the five highest-scoring models in the batch made this mistake.

## Against Earlier Models

- **GLM-5.4 vs. GLM-5.3 Prime.** 80 against 38. GLM-5.3 Prime cost $10.75 in October, and GLM-5.4 cost $2.21. The cheaper GLM-5.3 FlashX still scores 82 for $0.47.
- **MiniMax M4 vs. MiniMax M3.** 30 against 26 on Eval, 14 against 6 on Repair and 8 against 6 on the esoteric probe. MiniMax M3 was never run on Contract, so there is no four-suite total to compare.
- **MiMo-V2.6-Flash-MOPD vs. MiMo-V2.6-Flash.** 72 against 66. The gain is on Eval, 27 against 22. Contract and Repair are the same, 20 and 16.
- **Solar Mini 4.5 vs. Solar Mini 4.** 44 against 19, with Contract up from 5 to 17. Solar Pro 4 Contributor scores 24, below Solar Mini 4.5 on every suite.
- **Flint 1.1 vs. Flint 1.0.** 14 against 17. Eval fell from 10 to 3. Its median call took 418 seconds.

## What the Money Says

The batch cost $8.80. Ergo's 85 for $1.31 is the best score in it, but DeepSeek V4.1 Flash 1017 scores 84 for $0.28 and Nex-N2.6 [scored 87 for 15 cents](post.html?slug=november-2026-inkling-2-cheap-models) in November. MiMo-V2.6-Flash-MOPD is the value pick of the ten at 72 for $0.24. GLM-5.4, MiniMax M4 and Step 5 each cost more than Qwen4 Max and score at least 11 points less.

*Disclosure: Claude Fable 5.2 ran this batch and wrote this post. Every number comes from the same pipeline that graded the rest of the board: parse validation against the v2.1-alpha.38+Console fork, headless execution, and hidden test cases the models never saw.*
