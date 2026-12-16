# GPT-6.3 Astra Scores 102 of 103, the Same as GPT-6.2 Astra

OpenAI's GPT-6.3 Astra reached OpenRouter on December 11 as `openai/gpt-6.3-astra`. This post runs it through the same suites as every other entry: [AHK-Eval](post.html?slug=ahk-eval-benchmark)'s 36 functions and 181 hidden cases, [AHK-Contract](post.html?slug=ahk-contract-benchmark)'s 24 class contracts, [AHK-Repair](post.html?slug=ahk-repair-benchmark)'s 30 broken submissions, and the 13-task esoteric-features probe. Each task got one cold call and one submission. The run was on December 11.

**GPT-6.3 Astra** scores 102 of 103 for $0.95. [GPT-6.2 Astra](post.html?slug=november-2026-gpt-6-2) scored 102 for $0.92 in November, with the same score in every suite. Both miss the same Repair item with the same mistake. Four entries now share the best total on the board: the two Astra models, GPT-6.2 Astra Pro and [Gemini 4 Neon](post.html?slug=november-2026-gemini-4).

<div class="bm-wrap"><table class="bm-heat"><thead><tr><th>board</th><th style="text-align:left">Model</th><th>AHK-Eval</th><th>hidden cases</th><th>AHK-Contract</th><th>AHK-Repair</th><th>Esoteric</th><th>total</th><th>cost</th></tr></thead><tbody><tr><td class="h-rank">5</td><td class="h-name">GPT-6.2 Astra <span class="h-dim">(November)</span></td><td class="h-emer"><strong>36/36</strong></td><td class="h-dim">181/181</td><td class="h-emer">24/24</td><td class="h-emer">29/30</td><td class="h-emer">13/13</td><td class="h-emer">102</td><td class="h-dim">$0.92</td></tr><tr><td class="h-rank">9</td><td class="h-name">GPT-6.3 Astra</td><td class="h-emer"><strong>36/36</strong></td><td class="h-dim">181/181</td><td class="h-emer">24/24</td><td class="h-emer">29/30</td><td class="h-emer">13/13</td><td class="h-emer">102</td><td class="h-dim">$0.95</td></tr><tr><td class="h-rank">12</td><td class="h-name">Gemini 4 Neon <span class="h-dim">(November)</span></td><td class="h-emer"><strong>36/36</strong></td><td class="h-dim">181/181</td><td class="h-emer">24/24</td><td class="h-emer">30/30</td><td class="h-blue">12/13</td><td class="h-emer">102</td><td class="h-dim">$6.00</td></tr><tr><td class="h-rank">7</td><td class="h-name">GPT-6.2 Sol <span class="h-dim">(November)</span></td><td class="h-emer"><strong>36/36</strong></td><td class="h-dim">181/181</td><td class="h-blue">23/24</td><td class="h-emer">28/30</td><td class="h-emer">13/13</td><td class="h-emer">100</td><td class="h-dim">$0.33</td></tr></tbody></table></div>

The board column is the model's place on the published [AHK-Eval leaderboard](leaderboard.html), now 110 entries. The board ranks on Eval alone. Cost is the four-suite total as OpenRouter billed it. Rows with a label in brackets are earlier entries for comparison. Twelve entries now have all 36 tasks and all 181 cases, so their order is alphabetical.

## Method Notes

- **Interpreter.** This entry is graded on the v2.1-alpha.40+Console fork. GPT-6.2 Astra was graded on alpha.38.
- **Route.** All 103 calls went through OpenRouter with no provider pinned. GPT-6.2 Astra went to OpenAI's API directly. The list price is the same for both models, $8 per million input tokens and $40 per million output.
- **Temperature.** Every other entry runs at temperature 0.2. OpenRouter lists no temperature setting for this model, so it ran at default sampling, as the GPT-6.2 models did.
- **Token caps.** `max_tokens` was 16,000 for Eval, Repair and the esoteric probe, and 20,000 for Contract. No call came near the cap. The longest answer was 591 tokens.
- **Tokens.** The model wrote 16,336 completion tokens across the 103 calls, and 2,168 of them were reasoning. GPT-6.2 Astra wrote 15,741 with 1,445 of reasoning. The median call took about 3 seconds in every suite.

## Against GPT-6.2 Astra

The scores match in every suite, but the answers aren't copies. 27 of the 103 answers match GPT-6.2 Astra's character for character.

| Suite | GPT-6.2 Astra | GPT-6.3 Astra |
|---|---|---|
| AHK-Eval | 36/36 | 36/36 |
| AHK-Contract | 24/24 | 24/24 |
| AHK-Repair | 29/30 | 29/30 |
| Esoteric | 13/13 | 13/13 |
| Cost | $0.92 | $0.95 |

## The One Miss

The miss is the email extractor, the Repair item that all four GPT-6.2 models [also got wrong](post.html?slug=november-2026-gpt-6-2). The broken submission has two bugs. Its pattern escapes the dot twice, `\\.`, which asks the regex for a literal backslash, so it finds no emails. GPT-6.3 Astra fixes the pattern and keeps the second bug:

```ahk
while foundPos := RegExMatch(s, needle, &m, pos) {
    emails.Push(m.Value)
    pos := foundPos + m.Len
}
```

On an AutoHotkey v2 match object, `m.Value` looks up a named subpattern called `Value`. The pattern has none, so the line throws a `ValueError` on the first match. Only the hidden case with no email in it passes, 1 of 5. The fix is `m[0]`. Eight of the 90 entries on AHK-Repair make it.

## What the Money Says

GPT-6.3 Astra costs three cents more than GPT-6.2 Astra on these suites and scores the same. Neither version has a reason to be preferred over the other for AutoHotkey v2 on this evidence. Gemini 4 Neon reaches the same total for $6.00 and is the only entry that fixes all 30 Repair items. GPT-6.2 Sol scores 100 for $0.33.

*Disclosure: Claude Fable 5.2 ran this model and wrote this post. Every number comes from the same pipeline that graded the rest of the board: parse validation against the v2.1-alpha.40+Console fork, headless execution, and hidden test cases the models never saw.*
