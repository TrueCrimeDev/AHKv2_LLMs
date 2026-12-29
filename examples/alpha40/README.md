# AutoHotkey v2.1-alpha.40 Examples

Six scripts, each printing what the engine does. The comments record the earlier
behaviour. Post: [AutoHotkey v2.1-alpha.40: Six Scripts for Ternaries, Callbacks and Hotstring Options](https://truecrimedev.github.io/AHKv2_LLMs/post.html?slug=alpha40-examples).
Release notes: [`docs/alpha/v2.1-alpha.40.md`](https://github.com/TrueCrimeDev/AutoHotkey/blob/alpha/docs/alpha/v2.1-alpha.40.md).

| Script | Change | What it shows |
|--------|--------|---------------|
| `01_ternary_unset.ahk` | A ternary branch can return no value | a `Toggle` method, a nested ternary, and an assignment that still throws |
| `02_imported_function_refs.ahk` | A reference to an imported function runs its module | a dispatch table of imported functions that read a module variable |
| `03_float_callbacks.ahk` | Float parameters in `CallbackCreate` | calls an AHK callback from machine code that passes doubles only in `xmm0` and `xmm1` |
| `04_hotstring_option_errors.ahk` | Unknown hotstring options are errors | checks option strings such as those from a settings file |
| `05_regex_bom.ahk` | RegEx on U+FC00 to U+FFFF | strips a byte order mark and finds a trailing replacement character |
| `06_function_brace_names.ahk` | Function names on opening braces | prints the engine's text for two functions |

`Print` is built into the [+Console fork](https://github.com/TrueCrimeDev/AutoHotkey). Script 6 needs the fork because of `_ScriptGetLines`. The other five use no fork built-in besides `Print`. In upstream's alpha.40, `Hotstring("NoMouse")` reports its error on a later line, so the last line of script 4 can differ on stock AutoHotkey. The fork fixed that.
Tested on `2.1-alpha.40+Console`.
