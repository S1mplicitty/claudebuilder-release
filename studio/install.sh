#!/bin/sh
# ClaudeBuilder Studio for macOS and Linux: installs the program for this user and adds /claudebuilder to Claude Code.
# Running it again updates an older version. `sh install.sh --uninstall` takes it away again (what you made stays).
set -eu
HERE="$(cd "$(dirname "$0")" && pwd)"
PATH="$PATH:$HOME/.local/bin:$HOME/.cargo/bin"
command -v claudebuilder >/dev/null 2>&1 && claudebuilder studio --stop >/dev/null 2>&1 || true
if [ "${1:-}" = "--uninstall" ]; then
  claudebuilder studio --uninstall >/dev/null 2>&1 || true
  uv tool uninstall claudebuilder
  echo "ClaudeBuilder is removed. What you made is still in your ClaudeBuilder folder."
  exit 0
fi
WHL=$(ls "$HERE"/claudebuilder-*.whl 2>/dev/null | sort | tail -n 1)
[ -n "$WHL" ] || { echo "The file claudebuilder-....whl is missing next to this script. Unpack the whole zip first."; exit 1; }
if ! command -v uv >/dev/null 2>&1; then
  echo "1/3  Installing uv, which brings Python along (https://docs.astral.sh/uv/) ..."
  curl -LsSf https://astral.sh/uv/install.sh | sh
fi
echo "2/3  Installing ClaudeBuilder (the first time takes a few minutes) ..."
uv tool install --force --python 3.12 "$WHL"
PROGRAM="$(uv tool dir --bin)/claudebuilder"
DATA="${CLAUDEBUILDER_HOME:-$HOME/.claudebuilder}"
mkdir -p "$DATA"
[ -f "$HERE/cpm-validator.jar" ] && cp "$HERE/cpm-validator.jar" "$DATA/cpm-validator.jar"
echo "3/3  Adding /claudebuilder to Claude ..."
"$PROGRAM" studio --install
echo
echo "Done. Open the Claude app, go to Code, start a new session on this computer and type  /claudebuilder"
echo
"$PROGRAM" studio --check || true
