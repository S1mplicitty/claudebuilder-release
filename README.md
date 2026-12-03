# ClaudeBuilder

Minecraft builds, player skins and animated Custom Player Models that Claude designs, **reads as text** and
checks before showing you.

- Every build can be read as floor plans, facades, rooms and doors, with the game's physics, your build rules
  and a player walk-through checked at absolute coordinates. Every edit reports exactly what it changed.
- Skins read as front and back pixel maps with named colours; models as part silhouettes with sizes in blocks.
- Optional real-game checks on your own machine: physics in a real server, settling a build onto real
  generated terrain, and in-game screenshots.

Version 1.2.0.

## Install

All options need [uv](https://docs.astral.sh/uv/getting-started/installation/) (it installs Python and the
dependencies on first run).

### Claude Code

```
/plugin marketplace add S1mplicitty/claudebuilder-release
/plugin install claudebuilder@claudebuilder
```

This adds the MCP tools, the ClaudeBuilder skill (how to plan, read, critique and fix) and a `claudebuilder`
command for shell use.

### Claude Desktop

Download `claudebuilder-1.2.0.mcpb` from this repository and open it (or drag it onto Settings >
Extensions). Claude Desktop installs the dependencies with uv.

### claude.ai (skill only)

Upload `claudebuilder-skill-1.2.0.zip` in Settings > Capabilities > Skills. With code execution on, Claude
installs the bundled wheel (`pip install wheel/claudebuilder-1.2.0-py3-none-any.whl`) and uses the `claudebuilder` command line.

### Any MCP client

```
uvx --from https://github.com/S1mplicitty/claudebuilder-release/raw/main/plugin/dist/claudebuilder-1.2.0-py3-none-any.whl claudebuilder stdio
```

### Command line

```
uvx --from https://github.com/S1mplicitty/claudebuilder-release/raw/main/plugin/dist/claudebuilder-1.2.0-py3-none-any.whl claudebuilder understand my_build.schem
```

Commands: `understand`, `check`, `render`, `skin understand`, `model understand`, `simulate`, `site`
(`claudebuilder --help` for details).

## Real-game checks

`simulate` and `site` need a Minecraft Java server jar you download yourself from minecraft.net (Mojang's
files are never included here) and Java 25 for 26.x servers. In-game screenshots (`site --shots`) also need a
Linux machine with Xvfb, Mesa and xdotool.

## Textures

Renders use the bundled Pixel Perfection CE pack (CC BY-SA 4.0) unless your own Minecraft install is found.
