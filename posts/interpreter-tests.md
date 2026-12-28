# 671 regression checks for the AutoHotkey v2.1 interpreter

**230 programs run in both v2.0 compatibility mode and native v2.1 mode.** Another 211 run only in v2.1. That gives 671 checks across 441 programs, including eight generated import graphs.

<details class="tc-guide">
<summary>Test sources and expected results</summary>

Try [regex.unset-on-miss](#regex.unset-on-miss) and [its native v2.1 counterpart](#native-regex.unset-on-miss). Both start with a value in the output variable and run a regular expression that cannot match. Compatibility mode writes an empty string. Native v2.1 leaves the variable unset. An exit code of zero alone would miss the difference.

The catalog lists **expected results** for the December 27, 2026 suite. It includes checks for open regressions. Each normal script must also leave stderr empty. For a script that should fail to load, the runner checks the diagnostic pattern, the exit code and empty stdout. Debugger checks also validate the responses sent over the local DBGp connection.

The suite tests interpreter behavior. Fine-tuning examples and Rust comparisons supplied test ideas. No language model or Rust installation is involved.

- **319** checks come from the fix history of stock and alpha builds, including variations that change the order of reads, writes and imports.
- **288** checks distill fine-tuning examples into small scripts with explicit expectations.
- **64** checks cover the 30 Rust comparison scenarios and two command-line cases in both language modes.

The full suite targets Windows builds from v2.1-alpha.41 onward. On stock v2.0, use the 230 compatibility checks. The same test ID identifies a check on Win32 and x64.

</details>

<div id="interpreter-catalog">
  <p id="catalog-status" role="status">Loading the test catalog…</p>
  <a href="posts/interpreter-tests/checks.json" download="autohotkey-checks.json">Download all 671 checks as JSON</a>
</div>
