These five puzzles are the hardest set, one a day from December 7 to 11. Each one is built on a part of v2.1-alpha that the standard and beginner tiers leave alone, and each Part 2 asks for more than a faster loop.

The rules match the standard tier. A keycap counts only when the answer is right and the solution meets that day's alpha requirements. The page checks the answer; the requirements are on your honor. Every answer can be worked out in any language, but the requirements send you through the feature.

| Day | Title | Alpha focus | Puzzle core |
| :-- | :-- | :-- | :-- |
| 1 | Patch Bay | `&obj.prop` and `__Ref`, redefining a property under a live reference, `__Get` and `__Set` | Cables, rewired jacks and ghost jacks that become real when written, then crossed cables that flip the sign |
| 2 | Late Binding | `Class()`, `DefineProp`, `__Get` catch-alls, `HasProp`, changing a prototype's base | Prices worked out against the toy being priced, with catch-alls `HasProp` can't see, then prices that cache themselves |
| 3 | Window Paint | Structs passed to `DllCall`, GDI regions, `RECT[]` | Paint a wall with rectangles, then count its pieces after every stroke |
| 4 | Boot Order | Module bodies, lazy booting, module objects | The input is a file of modules that read each other while they start up |
| 5 | Sleigh Firmware | Function definition expressions, closures, unset returns | Compile a tiny machine into closures, then work out what it computes |

**Setup.** Start each solution with `#Requires AutoHotkey v2.1-alpha.39`, which also switches the script into v2.1 mode.

**Windows only.** Day 3 calls GDI functions in `gdi32.dll`, so it needs Windows.

**Code as input.** Day 4's input is an `.ahk` file. Save it next to your solution and load it with `#Import`, the same way as standard Day 4.
