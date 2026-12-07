# Advent of Hotkeys: Fifteen Puzzles for AutoHotkey v2.1-alpha

Advent of Hotkeys is a set of fifteen two-part puzzles in the style of Advent of Code, written for AutoHotkey v2, in three tiers. The standard tier (December 1–5) is built around v2.1-alpha.39 structs, unions, the maybe operators, modules and run-time types, with an optional beginner tier alongside it that runs on any v2 release. The expert tier (December 7–11) goes further: property references, classes built at run time, Win32 calls with structs, module boot order and closures.

**[Play Advent of Hotkeys](advent.html)**

**December 7 update:** [v2.1-alpha.40](https://github.com/AutoHotkey/AutoHotkey/releases/tag/v2.1-alpha.40) was released December 6. It fixes imported function references that did not trigger module initialization and permits a function call in the true branch of a ternary to return `unset`. These changes are particularly relevant to Boot Order and Sleigh Firmware. All 30 puzzle answers were validated on alpha.39; the full suite has not yet been revalidated on alpha.40. Keep alpha.39 for exact reproduction, and record your version if you try the new release. [Read the alpha.40 release overview](post.html?slug=alpha40-module-init-unset).

---

## How it works

- A puzzle opens at midnight EST each day. The standard tier and the optional beginner tier open December 1 to 5, and the expert tier opens December 7 to 11.
- Each puzzle has a story, a worked example with known answers, an input file and two parts. Part 2 unlocks when you solve Part 1.
- Every answer is an integer. The page checks it in your browser and awards a golden keycap for each part, 30 in all.
- Everyone gets the same input, so answers can be compared.
- Progress is kept in your browser's local storage. Nothing leaves your browser unless you post a solve to the leaderboard.

## The beginner tier

The optional [beginner tier](advent.html?tier=warmup) uses AutoHotkey for flavor. The puzzles are the familiar kinds: parse, simulate, search, then scale up. Each day ends with an optional alpha challenge.

| Day | Title | Puzzle type | Part 2 twist |
| :-- | :-- | :-- | :-- |
| 1 | Send Help | Parsing and counting | Reinterpret the same text as physical key wear |
| 2 | Hotstring Hangover | Text expansion | Recursive growth too large to build as a string |
| 3 | Window Pains | Rectangles on a grid | Z-order decides who owns each pixel |
| 4 | Caret Maze | Shortest path | New moves that slide until they hit a wall |
| 5 | Alt-Tab Avalanche | List simulation | Repeat the macro a trillion times |

## The standard tier

In the [standard tier](advent.html?tier=alpha) the alpha feature is the subject of the puzzle. Each day lists alpha requirements, such as reading every record through a `struct` with `At()` and calling no `NumGet`. A keycap counts only when the answer is right and the solution meets them. The page can check the answer; the requirements are on your honor.

| Day | Title | Alpha focus | Puzzle core |
| :-- | :-- | :-- | :-- |
| 1 | Flight Recorder | `struct`, alignment, `#StructPack` | Decode binary records compiled with four different packings |
| 2 | Union Station | `union` blocks, nested structs, typed arrays, `At()` | Replay a window journal, then replay it as a linked list |
| 3 | Maybe Next Year | `?`, `??`, `??=`, `?.`, `unset`, v2.1 mode | A sparse ledger with fallbacks, aliasing and time-stamped queries |
| 4 | Plugin Pileup | `#Module`, `#Import`, module objects | The input is code: twelve modules that all export the same names |
| 5 | Schema Sleigh | `Class(Struct)`, `DefineProp`, run-time types | Build every struct from a schema you only see at run time |

Each standard day also names what the docs leave for you to discover, such as how far a `#StructPack` directive reaches or when a module's body runs.

## The expert tier

The [expert tier](advent.html?tier=expert) opens December 7–11. It works the same way as the standard tier, with harder puzzles and the parts of v2.1-alpha the standard tier leaves alone. Each Part 2 asks for more than a faster loop.

| Day | Title | Alpha focus | Puzzle core |
| :-- | :-- | :-- | :-- |
| 1 | Patch Bay | `&obj.prop` and `__Ref`, redefining a property under a live reference, `__Get` and `__Set` | Cables, rewired jacks and ghost jacks that become real when written, then crossed cables that flip the sign |
| 2 | Late Binding | `Class()`, `DefineProp`, `__Get` catch-alls, `HasProp`, changing a prototype's base | Prices worked out against the toy being priced, with catch-alls `HasProp` can't see, then prices that cache themselves |
| 3 | Window Paint | Structs passed to `DllCall`, GDI regions, `RECT[]` | Paint a wall with rectangles, then count its pieces after every stroke |
| 4 | Boot Order | Module bodies, lazy booting, module objects | The input is a file of modules that read each other while they start up |
| 5 | Sleigh Firmware | Function definition expressions, closures, unset returns | Compile a tiny machine into closures, then work out what it computes |

Day 3 calls GDI functions, so it needs Windows.

## Answer checking

The repository holds salted SHA-256 hashes of the answers, not the answers. Your browser hashes what you type and compares. A short integer can be recovered from its hash by brute force, so the keycaps are an honor system.

## Leaderboard

Each tier has a [leaderboard](advent.html?tier=alpha&board=1). Save your GitHub username on the leaderboard page, then post a solve from its puzzle page. Posting opens a GitHub issue under your account with a proof built from your username and your answer, never the answer itself. A GitHub Action checks the proof against the real answers, adds the solve to the board and closes the issue, usually within a few minutes.

Scoring follows Advent of Code's private leaderboards: on each part, the first player to post a solve earns one point for every player on that tier's board, the next earns one fewer, and so on. A solve's time is when its issue was posted. Everyone shares the same input, so the board is still on the honor system.

## Status

- Two independent Python solvers agree on every example and every full-input answer. The binary layouts were also checked against Python's `ctypes`, which lays structs out the way a C compiler does.
- Every day also has a solution written for AutoHotkey v2.1-alpha.39 that meets its requirements, run on that build under Wine, and all 30 answers match. The standard Day 4 input loads in alpha.39 with path-qualified imports.
- The expert days were generated and solved twice: by a Python solver and by the AutoHotkey solution. For Window Paint, the AutoHotkey solution's GDI regions agree with a grid count in Python. For Boot Order, the Python solver's model of the rules matched alpha.39's real boot order on four different module files.
- The alpha requirements were written from the [alpha docs](https://www.autohotkey.com/docs/alpha/). If a requirement turns out stricter than alpha.39 allows, relax it and keep the answer.
