# AutoHotkey v2.1-alpha.40: Module Initialization and Unset Returns

AutoHotkey [v2.1-alpha.40](https://github.com/AutoHotkey/AutoHotkey/releases/tag/v2.1-alpha.40) was released December 6, 2026, one day before the expert tier of [Advent of Hotkeys](advent.html?tier=expert) opens. This is primarily a bug-fix release rather than a new syntax release. Two fixes matter especially for code that combines modules, first-class functions and optional values.

## Imported function references now initialize the module

Alpha.40 fixes a case where taking a reference to an imported function did not execute the module. That matters for dispatch tables, callbacks and plug-ins: obtaining a function object is not necessarily the same operation as calling the function.

When investigating initialization order, test both a direct call and obtaining a reference to the imported function before its first call. In particular, don't use the old behavior as a rule for deciding when module-level initialization occurs.

This is relevant to Expert Day 4, **Boot Order**, which is built around modules that read one another during startup.

## A ternary branch can return unset

The release also fixes the true branch of a ternary expression so that the function call in `a ? b() : c()` can return `unset`. Code using functions that return an optional result can encounter this without directly writing the literal `unset` in the expression.

This matters for optional lookups and closure-based dispatch, where absence is a meaningful result rather than an empty string or zero. Test the missing-result path as well as the normal value path. Expert Day 5, **Sleigh Firmware**, combines closures and unset returns; it is a natural place to keep this change in mind.

## Other fixes in alpha.40

| Area | Change |
| :-- | :-- |
| Native callbacks | Corrects `CallbackCreate` handling of Float arguments and return values. |
| Debugger | Corrects breakpoints on parameter default initializers, a regression from alpha.39. |
| Exception reporting | Restores the original line in the error dialog when an exception is rethrown, a regression from alpha.31. |
| Hotkeys and imports | Prevents `#SuspendExempt` in an imported file from affecting `Hotkey()`. |
| Error dialogs | Displays the function name when its opening brace is visible. |

## Which version should you use for Advent?

The fifteen Advent puzzles, including all five expert days, were validated with v2.1-alpha.39. The expert tier runs December 7–11. Alpha.40 is now available, but the complete puzzle suite has not been revalidated on that release for this update.

Use alpha.39 to reproduce the documented validation environment. If you try alpha.40, record the exact version when investigating a discrepancy, particularly in Boot Order and Sleigh Firmware. The release notes alone do not establish that a puzzle answer changes.

The same distinction matters for LLM evaluations: keep the interpreter build attached to each run and revalidate the hidden tests before comparing results across builds. A change in interpreter behavior is not evidence of a change in model ability.

[Download AutoHotkey v2.1-alpha.40](https://github.com/AutoHotkey/AutoHotkey/releases/tag/v2.1-alpha.40) · [Play Advent of Hotkeys](advent.html?tier=expert) · [Alpha documentation](https://www.autohotkey.com/docs/alpha/)

*Source: the official alpha.40 release notes. The changes above are release-note analysis, not new execution or benchmark results.*
