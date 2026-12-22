---
name: claudebuilder
description: Open ClaudeBuilder Studio, a page on this computer where the user makes Minecraft structures, skins, models and resource packs together with Claude. Use it when the user types /claudebuilder or asks to open or stop ClaudeBuilder.
argument-hint: "[stop]"
allowed-tools: mcp__plugin_claudebuilder_claudebuilder__studio_open, mcp__claudebuilder__studio_open, Bash(uvx --from *claudebuilder* claudebuilder studio*), PowerShell(uvx --from *claudebuilder* claudebuilder studio*)
---
Start ClaudeBuilder Studio and give the user its link.

1. Call the tool `studio_open` of the ClaudeBuilder server (with `stop: true` when the arguments below say stop).
   When there is no such tool, run exactly this instead and wait for it to finish (the first start can take a few minutes,
   because it downloads what it needs); add `--stop` to stop it:

   `uvx --from "${CLAUDE_PLUGIN_ROOT}/dist/claudebuilder-1.10.0-py3-none-any.whl" claudebuilder studio`
2. Answer with one short line and the address as a clickable Markdown link, for example
   **[Open ClaudeBuilder](http://127.0.0.1:47900)**. Add in one line what the result says about Claude Code missing or not being
   signed in, if it says so.

Do nothing else: everything further happens on that page. Do not build anything here yourself.

Arguments: $ARGUMENTS
