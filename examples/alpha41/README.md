# AutoHotkey v2.1-alpha.41 Examples

Four scripts, each printing what the engine does. The comments record the earlier
behaviour. Post: [AutoHotkey v2.1-alpha.41: Four Scripts for Module Startup Order](https://truecrimedev.github.io/AHKv2_LLMs/post.html?slug=alpha41-examples).
Release notes: [`docs/alpha/v2.1-alpha.41.md`](https://github.com/TrueCrimeDev/AutoHotkey/blob/alpha/docs/alpha/v2.1-alpha.41.md).

| Script | Change | What it shows |
|--------|--------|---------------|
| `01_startup_order.ahk` | Module startup order | four modules that print their position in the order |
| `02_lazy_and_norun.ahk` | `*Lazy` and `*NoRun` | a dictionary that loads on first use and a plugin that runs after the main code |
| `03_module_thread_settings.ahk` | Settings stay in their module | a library that changes window settings without changing the main script's |
| `04_file_and_mod_fixes.ahk` | `FileGetSize`, `FileGetTime` and `Mod` | wildcard paths that are now rejected, and the smallest Int64 divided by -1 |

`Print` is built into the [+Console fork](https://github.com/TrueCrimeDev/AutoHotkey). The scripts use no fork built-in besides `Print`.
Tested on `2.1-alpha.41+Console`.
