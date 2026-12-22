# ClaudeBuilder

Minecraft builds, player skins and animated Custom Player Models that Claude designs, **reads as text** and
checks before showing you.

- Every build can be read as floor plans, facades, rooms and doors, with the game's physics, your build rules
  and a player walk-through checked at absolute coordinates. Every edit reports exactly what it changed.
- Skins read as front and back pixel maps with named colours; models as part silhouettes with sizes in blocks.
- Optional real-game checks on your own machine: physics in a real server, settling a build onto real
  generated terrain, and in-game screenshots.

Version 1.10.0.

## Install

All options need [uv](https://docs.astral.sh/uv/getting-started/installation/) (it installs Python and the
dependencies on first run).

### The studio, with an installer

Download `ClaudeBuilder-Studio-1.10.0.zip` from the [latest release](https://github.com/S1mplicitty/claudebuilder-release/releases/latest) and unpack it. On
Windows double-click "Install ClaudeBuilder.cmd"; on macOS and Linux run `sh install.sh`. Then start a new session in Claude Code
on your computer and type `/claudebuilder`. It uses your own installed and signed-in Claude Code.

### Claude Code

```
/plugin marketplace add S1mplicitty/claudebuilder-release
/plugin install claudebuilder@claudebuilder
```

Then type `/claudebuilder`: a page opens on your computer where you make structures, skins, models and resource packs together
with Claude, in a chat with a live preview. It works with your own Claude plan, and everything is saved in `Documents/ClaudeBuilder`.

This adds:

- the `/claudebuilder` command and its local studio;
- the MCP server (it starts with the core tools to save context; Claude calls the rest with `tool_run` or lists them with `tools_enable`),
  with a local viewer on 127.0.0.1 so every result has a link;
- four skills: `minecraft-builds`, `minecraft-skins`, `minecraft-models`, `minecraft-resource-packs`;
- commands `/claudebuilder:build`, `/claudebuilder:review`, `/claudebuilder:skin`, `/claudebuilder:model`,
  `/claudebuilder:pack`, `/claudebuilder:doctor`;
- the `build-critic` agent, an independent reviewer;
- hooks: a uv check at session start, and a reminder to fix rule-check findings an edit introduced;
- a `claudebuilder` command for shell use.

### Claude Desktop

Download `claudebuilder-1.10.0.mcpb` from this repository and open it (or drag it onto Settings >
Extensions). Claude Desktop installs the dependencies with uv. Its settings take an optional Minecraft server
jar for real-game checks, the viewer port, the tool set and a hosted viewer URL. Write `/claudebuilder` in a chat to open the
studio (it needs Claude Code on the same computer, signed in once with `claude auth login`).

### claude.ai (skills)

Upload any of `skills/minecraft-builds-1.10.0.zip`, `skills/minecraft-skins-1.10.0.zip`,
`skills/minecraft-models-1.10.0.zip` and `skills/minecraft-resource-packs-1.10.0.zip` in Settings > Capabilities > Skills. With code execution on, Claude
installs the bundled wheel with only what the file commands need
(`pip install --no-deps wheel/claudebuilder-1.10.0-py3-none-any.whl numpy scipy pillow`) and uses the `claudebuilder` command line.

### Any MCP client

```
uvx --from https://github.com/S1mplicitty/claudebuilder-release/raw/main/plugin/dist/claudebuilder-1.10.0-py3-none-any.whl claudebuilder stdio
```

### Command line

```
uvx --from https://github.com/S1mplicitty/claudebuilder-release/raw/main/plugin/dist/claudebuilder-1.10.0-py3-none-any.whl claudebuilder understand my_build.schem
```

Commands: `understand`, `check`, `create`, `edit`, `ops`, `rules`, `render`, `skin understand`,
`model understand`, `simulate`, `site`, `doctor` (`claudebuilder --help` for details). `claudebuilder doctor`
checks uv, Java, the server jar and the viewer port and says what to install.

## Minecraft servers

`server-plugin/ClaudeBuilder-Server-*.jar` links a Paper server (1.21 or newer, with WorldEdit) to the studio: select a place, type
`/claudebuilder send`, and what Claude changes there is built on the server through WorldEdit once you allow it. Put the jar in the
server's `plugins` folder, type `/claudebuilder link` in the game and paste the code into the studio under "Connect a server".
A server on the internet has to let port 47825 through.

## Scout mod

`mod/claudebuilder-scout-*.jar` (Fabric) sends builds from your world to Claude with their surroundings, shows
what Claude highlights, previews skins, and places builds Claude sends you (`/cb place`, needs cheats or op).

## Checking downloads

`sha256sum -c SHA256SUMS` checks every file. Releases are published from this repository's Actions workflow.

## Real-game checks

`simulate` and `site` need a Minecraft Java server jar you download yourself from minecraft.net (Mojang's
files are never included here) and Java 25 for 26.x servers. In-game screenshots (`site --shots`) also need a
Linux machine with Xvfb, Mesa and xdotool.

## Textures

Renders use the bundled Pixel Perfection CE pack (CC BY-SA 4.0) unless your own Minecraft install is found.

ClaudeBuilder is an independent project, not made, endorsed or supported by Anthropic or Mojang.
