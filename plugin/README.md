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

- **MCP server** `claudebuilder` (starts with the core tools; `tools_enable` turns on the rest) and a local
  viewer on 127.0.0.1 so every result has a link.
- **Skills**: `minecraft-builds`, `minecraft-skins`, `minecraft-models`.
- **Commands**: `/claudebuilder:build`, `/claudebuilder:review`, `/claudebuilder:skin`, `/claudebuilder:model`,
  `/claudebuilder:doctor`.
- **Agent**: `build-critic`, an independent reviewer that reads a build and returns findings with coordinates.
- **Hooks**: a check for uv at session start, and a reminder to fix any rule-check findings a build edit
  introduced.
- **Command line**: `claudebuilder` (understand, check, create, edit, render, doctor, ...).

Needs [uv](https://docs.astral.sh/uv/). Real-game checks need your own Minecraft server jar
(`CLAUDEBUILDER_MC_SERVER_JAR`); Mojang's files are never included.
