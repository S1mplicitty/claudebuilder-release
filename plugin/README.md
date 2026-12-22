# ClaudeBuilder plugin

Minecraft builds, player skins and animated Custom Player Models that Claude designs, reads as text and checks
before showing you. Every build reads as floor plans, facades, rooms and doors with physics, build-rule and
walk-through checks at absolute coordinates; every edit reports what it changed and which findings it introduced
or resolved. Skins read as pixel maps with named colours, models as part silhouettes with sizes in blocks.

Install:

```
/plugin marketplace add S1mplicitty/claudebuilder-release
/plugin install claudebuilder@claudebuilder
```

What it adds to Claude Code:

- **`/claudebuilder`**: opens the studio, a page on your computer where you make structures, skins, models and resource
  packs together with Claude, in a chat with a live preview. Open files you have (Litematica, WorldEdit, skins, CPM, Blockbench,
  resource packs) and point at what should change. Everything is saved in `Documents/ClaudeBuilder`.
- **MCP server** `claudebuilder` (starts with the core tools; `tool_run` calls the rest, `tools_enable` lists them) and a local
  viewer on 127.0.0.1 so every result has a link.
- **Skills**: `minecraft-builds`, `minecraft-skins`, `minecraft-models`, `minecraft-resource-packs`.
- **Commands**: `/claudebuilder:build`, `/claudebuilder:review`, `/claudebuilder:skin`, `/claudebuilder:model`,
  `/claudebuilder:doctor`.
- **Agent**: `build-critic`, an independent reviewer that reads a build and returns findings with coordinates.
- **Hooks**: a check for uv at session start, and a reminder to fix any rule-check findings a build edit
  introduced.
- **Command line**: `claudebuilder` (guide, create, edit, understand, judge, render, check, doctor, ...).

Needs [uv](https://docs.astral.sh/uv/). Real-game checks need your own Minecraft server jar
(`CLAUDEBUILDER_MC_SERVER_JAR`); Mojang's files are never included.
