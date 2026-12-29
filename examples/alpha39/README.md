# AutoHotkey v2.1-alpha.39 Examples

Four scripts, each printing what the engine does. The comments record the earlier
behaviour. Post: [AutoHotkey v2.1-alpha.39: Four Scripts for Function Definitions and Fixes](https://truecrimedev.github.io/AHKv2_LLMs/post.html?slug=alpha39-examples).
Release notes: [`docs/alpha/v2.1-alpha.39.md`](https://github.com/TrueCrimeDev/AutoHotkey/blob/alpha/docs/alpha/v2.1-alpha.39.md).

| Script | Change | What it shows |
|--------|--------|---------------|
| `01_function_expressions_in_if.ahk` | Function definitions under `if` and `else` | picks one of three formatters, then builds two closures that keep a counter |
| `02_function_line_lists.ahk` | Function bodies are separate line lists | prints the engine's lines around a statement inside a function and one outside it |
| `03_wingettransparent.ahk` | `WinGetTransparent` returns `""` | reads the level of a hidden window and restores it after a temporary change |
| `04_module_variable_refs.ahk` | References to module variables | passes module variables ByRef and assigns through a stored reference |

`Print` is built into the [+Console fork](https://github.com/TrueCrimeDev/AutoHotkey). Script 2 needs the fork because of `_ScriptGetLines`. The other three use no fork built-in besides `Print`.
Tested on `2.1-alpha.40+Console`.
