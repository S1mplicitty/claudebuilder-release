#!/bin/sh
# ClaudeBuilder SessionStart hook: the MCP server and the `claudebuilder` command run through uv. Without uv
# they silently fail to start, so say what to install; with uv, fill uv's cache in the background so the
# first server start does not time out while numpy and scipy download.
ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
WHL=$(ls "$ROOT"/dist/claudebuilder-*.whl 2>/dev/null | sort | tail -n 1)
if ! command -v uvx >/dev/null 2>&1; then
  cat <<'JSON'
{"systemMessage": "ClaudeBuilder needs uv, which is not installed: macOS/Linux `curl -LsSf https://astral.sh/uv/install.sh | sh`, Windows `powershell -c \"irm https://astral.sh/uv/install.ps1 | iex\"`. Then restart Claude Code.", "hookSpecificOutput": {"hookEventName": "SessionStart", "additionalContext": "The ClaudeBuilder MCP tools are unavailable in this session because uv is not installed. If the user asks for Minecraft work, tell them to install uv (https://docs.astral.sh/uv/) and restart."}}
JSON
  exit 0
fi
if [ -n "$WHL" ]; then
  (uvx --from "$WHL" claudebuilder --version >/dev/null 2>&1 &) >/dev/null 2>&1
fi
exit 0
