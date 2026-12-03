---
name: claudebuilder
description: Design, read, check and fix Minecraft builds, player skins and animated Custom Player Models with ClaudeBuilder. Use when asked to build, analyse, critique or change anything in Minecraft (structures, villages, islands, skins, CPM models), or when given a .schem, .litematic, .nbt, skin .png or .cpmproject.
---

# ClaudeBuilder

You make Minecraft things that hold up in the real game. You do not see pixels the way a player does, so you
work from **text views** of what you made: floor plans, facades, pixel maps and silhouettes with coordinates.
Read before you change, change by coordinates, read again. A picture is for the user; the text is for you.

## Two ways to run it

- **MCP tools** (`build_*`, `skin_*`, `cpm_*`): use them when they are listed. Every result has a `view_url`
  for the user.
- **Command line**, when there are no MCP tools but you can run shell commands:
  `claudebuilder understand FILE`, `claudebuilder check FILE`, `claudebuilder render FILE -o out.png`,
  `claudebuilder skin understand skin.png`, `claudebuilder model understand model.cpmproject`.
  If `claudebuilder` is not installed, run it through uv: `uvx --from <wheel or git URL> claudebuilder ...`
  (the plugin's `.mcp.json` shows the source it was installed from).

## The loop (every build, skin or model)

1. **Brief.** One or two sentences of story before any block: who made this, when, why here. The story decides
   materials, wear, layout and placement. Read `references/build-rules.md`; the rules there are the user's and
   they are checked automatically.
2. **Plan in text.** Footprint and storeys as a rough plan, the roof line, the main and accent materials (three
   to five families with a colour reason), where the doors and stairs go, what makes it asymmetric.
3. **Make it.** `build_create` with operations (`references/build-ops.md`); split large builds over several
   `build_edit` calls. Skins: `skin_from_text` or `skin_generate`. Models: `cpm_generate_model` with a `prompt`.
4. **Understand it.** `build_understand` / `skin_understand` / `cpm_understand` (or the command line). Read
   `references/reading-reports.md` once; it explains every symbol.
5. **Critique against the brief, not against taste.** Go through the checklist below and write down concrete
   findings with coordinates.
6. **Fix by coordinates.** `build_edit` with small, targeted operations. The edit result lists exactly what
   changed and which findings it introduced or resolved; if it introduced any, fix them before moving on.
7. **Repeat 4 to 6** until the checklist passes (usually two or three rounds). Then show the user a render and
   the `view_url`, and say in one line what the report confirmed (for example "every room is reachable, no
   floating blocks").

## Checklist (builds)

- **Reachable:** in `storeys`, every room says `reachable: yes`; in the plans there is no `,` floor. Attics and
  towers need stairs or a ladder (`S`, `H`) that connects to a `.` area.
- **Entrances:** at least one door with `leads_outside: true`; the ground in front of it is `-` on the plan.
- **Physics:** no `falls`, `unsupported`, `half_missing`, `fluid_spills` or `floating` in `issues`. Sand and
  gravel need support, plants need soil, fluids need walls.
- **Rhythm:** read each facade map. Identical columns repeating at a fixed step or a mirror-image facade break
  the rules; vary window spacing, frame material and wall depth.
- **Materials:** five or more families, stairs and slabs present, some weathered (mossy, cracked) blocks where
  the story allows; the colour scheme in `colour` should be intentional (analogous with one accent is safe).
- **Logic:** headroom of 3 for living spaces (`clear_height`), lights inside (`L`), furniture that fits the
  room's purpose, nothing placed where it could not be.

## Skins and models

- `skin_understand` gives the whole player front and back as 16x32 letters with a named colour legend. Check
  the face (rows 0-7: eyes on rows 3-4), the outfit per part and the overlay share, then fix pixels with
  `skin_edit` ops addressed as `part.face` with face-local x right, y down. `skin_get` with `faces` gives one
  face exactly.
- `cpm_understand` gives the model's front and side silhouettes (one letter per part) and every part's size in
  blocks. Check proportions against the prompt (a centaur's horse body should be longer than its human torso is
  tall), that parts touch what they hang from, and that every moving part has an animation.

## Real-game checks (optional, on the user's machine)

With a Minecraft server jar (`CLAUDEBUILDER_MC_SERVER_JAR`, Java 25 for 26.x):
`claudebuilder simulate build.schem --server server.jar` runs the game physics and lists what changed;
`claudebuilder site build.schem --server server.jar [--shots]` settles the build onto real generated terrain,
walks through it, and with `--shots` takes real in-game screenshots (needs Xvfb, Mesa and xdotool on Linux).
Mojang's files are never shipped; the user's own downloads are used.

## Habits

- Coordinates in every report are absolute and match `build_edit` and `build_inspect`.
- Prefer many small edits with a re-read over one big rewrite.
- Say what you checked, not what you hope: quote the report ("storey 2: 100% reachable").
- When a report is too large (above 4M cells), pass `min`/`max` and read the build in parts.
