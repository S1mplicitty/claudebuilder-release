# ClaudeBuilder

Minecraft builds, player skins and animated Custom Player Models that Claude designs, **reads as text** and
checks before showing you.

- Every build can be read as floor plans, facades, rooms and doors, with the game's physics, your build rules
  and a player walk-through checked at absolute coordinates. Every edit reports exactly what it changed.
- Skins read as front and back pixel maps with named colours; models as part silhouettes with sizes in blocks.
- Optional real-game checks on your own machine: physics in a real server, settling a build onto real
  generated terrain, and in-game screenshots.

Version 1.4.0.

## Install

All options need [uv](https://docs.astral.sh/uv/getting-started/installation/) (it installs Python and the
dependencies on first run).

### Claude Code

```
/plugin marketplace add S1mplicitty/claudebuilder-release
/plugin install claudebuilder@claudebuilder
```

This adds:

- the MCP server (it starts with the core tools to save context; Claude turns on the rest with `tools_enable`),
  with a local viewer on 127.0.0.1 so every result has a link;
- three skills: `minecraft-builds`, `minecraft-skins`, `minecraft-models`;
- commands `/claudebuilder:build`, `/claudebuilder:review`, `/claudebuilder:skin`, `/claudebuilder:model`,
  `/claudebuilder:doctor`;
- the `build-critic` agent, an independent reviewer;
- hooks: a uv check at session start, and a reminder to fix rule-check findings an edit introduced;
- a `claudebuilder` command for shell use.

### Claude Desktop

Download `claudebuilder-1.4.0.mcpb` from this repository and open it (or drag it onto Settings >
Extensions). Claude Desktop installs the dependencies with uv. Its settings take an optional Minecraft server
jar for real-game checks, the viewer port, the tool set and a hosted viewer URL.

### claude.ai (skills)

Upload any of `skills/minecraft-builds-1.4.0.zip`, `skills/minecraft-skins-1.4.0.zip` and
`skills/minecraft-models-1.4.0.zip` in Settings > Capabilities > Skills. With code execution on, Claude
installs the bundled wheel with only what the file commands need
(`pip install --no-deps wheel/claudebuilder-1.4.0-py3-none-any.whl numpy scipy pillow`) and uses the `claudebuilder` command line.

### Any MCP client

```
uvx --from https://github.com/S1mplicitty/claudebuilder-release/raw/main/plugin/dist/claudebuilder-1.4.0-py3-none-any.whl claudebuilder stdio
```

### Command line

```
uvx --from https://github.com/S1mplicitty/claudebuilder-release/raw/main/plugin/dist/claudebuilder-1.4.0-py3-none-any.whl claudebuilder understand my_build.schem
```

Commands: `understand`, `check`, `create`, `edit`, `ops`, `rules`, `render`, `skin understand`,
`model understand`, `simulate`, `site`, `doctor` (`claudebuilder --help` for details). `claudebuilder doctor`
checks uv, Java, the server jar and the viewer port and says what to install.

## Scout mod

`mod/claudebuilder-scout-*.jar` (Fabric) sends builds from your world to Claude with their surroundings, shows
what Claude highlights, previews skins, and places builds Claude sends you (`/cb place`, needs cheats or op).
Version 0.3.0 is for Minecraft 1.21.1 with Fabric Loader 0.16.5+ and Fabric API; put the jar in `.minecraft/mods`.
It also floats a build's notes and open issues as text labels in the world.

## Checking downloads

`sha256sum -c SHA256SUMS` checks every file. Releases are published from this repository's Actions workflow.

## Real-game checks

`simulate` and `site` need a Minecraft Java server jar you download yourself from minecraft.net (Mojang's
files are never included here) and Java 25 for 26.x servers. In-game screenshots (`site --shots`) also need a
Linux machine with Xvfb, Mesa and xdotool.

## Textures

Renders use the bundled Pixel Perfection CE pack (CC BY-SA 4.0) unless your own Minecraft install is found.
