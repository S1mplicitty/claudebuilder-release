---
name: minecraft-builds
description: Design, read, check and fix Minecraft builds (houses, castles, villages, islands, ships) with ClaudeBuilder, as text floor plans and facades with physics and rule checks. Use when asked to build, analyse, critique or change a Minecraft structure, or when given a .schem, .litematic, .nbt or Scout capture.
---

# Minecraft builds with ClaudeBuilder

You do not see blocks the way a player does, so you work from **text views** of what you made: floor plans,
facades, doors and rooms with absolute coordinates. Read before you change, change by coordinates, read again.
A render is for the user; the text is for you.

## Two ways to run it

- **MCP tools** (`build_*`) when they are listed. If a tool named here is missing, the session started with a
  smaller set: call `tools_enable(["build"])`.
- **Command line** when there are no MCP tools but you can run commands (claude.ai code execution, CI):
  `claudebuilder create --ops ops.json -o b.schem`, `claudebuilder edit b.schem --ops fix.json`,
  `claudebuilder understand b.schem`, `claudebuilder check b.schem`, `claudebuilder render b.schem -o v.png`,
  `claudebuilder ops` (the operation language), `claudebuilder rules builds`. Install, if needed, from the wheel
  that ships with this skill: `pip install --no-deps wheel/claudebuilder-*.whl numpy scipy pillow` (the file
  commands need nothing else).

## The rules come from the tool

The user's build rules are versioned on the server. Read them with `generation_rules(kind="builds")` (or
`claudebuilder rules builds`) before the first build of a session and pass `rules_version` to `build_create`,
`build_edit` and `build_generate`; they refuse to run without the current one and return the rules instead.
Never work from a remembered copy.

## The loop

1. **Brief.** One or two sentences of story before any block: who made this, when, why here. The story decides
   materials, wear, layout and placement.
2. **Plan in text.** Footprint and storeys, roof line, three to five material families with a colour reason,
   where doors and stairs go, what makes it asymmetric.
3. **Make it.** `build_create` with operations (`build_create`'s description lists them, or `claudebuilder ops`);
   split large builds over several `build_edit` calls.
4. **Understand it.** `build_understand` (`claudebuilder understand`). `references/reading-reports.md` explains
   every symbol; read it once.
5. **Critique against the brief, not taste.** Go through the checklist and write findings with coordinates.
   For an independent read, hand the capture_id and the brief to the `build-critic` agent if it is available.
6. **Fix by coordinates.** Small `build_edit` calls. Each result lists what changed and which findings it
   introduced or resolved; fix anything introduced before moving on.
7. **Repeat 4 to 6** until the checklist passes (usually two or three rounds). Then show the user the render and
   the view link, and quote what the report confirmed ("storey 2: 100% reachable, no physics findings").

`references/worked-example.md` walks one round of this loop on a real report.

## Checklist

- **Reachable:** every room in `storeys` says `reachable: yes`; no `,` floor in the plans. Attics and towers
  need `S` or `H` connected to a `.` area. The ground outside the door must be `-` (a player needs somewhere to
  stand: a build floating in the void is unreachable).
- **Entrances:** at least one door with `leads_outside: true`.
- **Physics:** no `falls`, `unsupported`, `half_missing`, `fluid_spills` or `floating` in `issues`.
- **Rhythm:** identical columns at a fixed step or a mirror-image facade break the rules; vary window spacing,
  frame material and wall depth.
- **Materials:** five or more families, stairs and slabs, weathered variants where the story allows, an
  intentional colour scheme (`colour`).
- **Logic:** headroom of 3 for living spaces, lights inside (`L`), furniture that fits each room, nothing
  placed where it could not be.
- **Real game (when a server jar is set up):** `build_site_check` settles the build onto real terrain, runs the
  game and walks through it; its findings then appear as `realgame` in `build_understand`.

## Showing results

Results carry `view_url`: the hosted site, or a viewer the local server runs on 127.0.0.1. When it is empty
(the result says so in `view`), show the attached render instead and offer `build_export` for a .schem.

## Habits

- Coordinates in every report are absolute and match `build_edit` and `build_inspect`.
- Prefer many small edits with a re-read over one big rewrite.
- Say what you checked, not what you hope.
- Above 4M cells, pass `min`/`max` to `build_understand` and read the build in parts.
