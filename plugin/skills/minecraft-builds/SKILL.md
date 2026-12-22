---
name: minecraft-builds
description: Design, read, check and fix Minecraft builds (houses, castles, villages, islands, ships) with ClaudeBuilder, as text floor plans and facades with physics and rule checks. Use when asked to build, analyse, critique or change a Minecraft structure, or when given a .schem, .litematic, .nbt or Scout capture.
---

# Minecraft builds with ClaudeBuilder

You work with two senses: **pictures** (`design_check`, `build_view`, `build_look`) for shape, colour and whether
someone would name the subject at once, and **text views** (`build_understand`) for reach, doors, physics and exact
coordinates. A build that only passes the text checks is usually correct and dull; look at every picture.

**Name what you build.** Give every op an `id` and a `role` (and `room`, `storey`, `phase` where they apply). The
tool then remembers what each block is part of, so later you change "the north wall of the kitchen" with a
selector instead of recounting coordinates, `build_diff` says what changed per part, and `build_understand`
shows a site > building > storey > room tree instead of guessing.

## Two ways to run it

- **MCP tools** (`build_*`) when they are listed. A tool named here that is not listed still runs:
  `tool_run(name="build_elements", arguments={...})`; without arguments it shows the tool's parameters.
  `tools_enable(["build"])` lists the whole group.
- **Command line** when there are no MCP tools but you can run commands (claude.ai code execution, CI):
  `claudebuilder create --ops ops.json -o b.schem`, `claudebuilder edit b.schem --ops fix.json`,
  `claudebuilder understand b.schem`, `claudebuilder check b.schem`, `claudebuilder render b.schem -o v.png`,
  `claudebuilder guide "a pirate ship"` (advice and a finished example), `claudebuilder ops` (the operation language),
  `claudebuilder rules builds`, `claudebuilder judge b.schem --brief brief.json`, and `elements`, `look`, `drawing`,
  `handover`, `materials`, `diff`, `verify` (meaning is kept in a `<name>.cb/` folder next to the file); from
  Python, `from claudebuilder import api`. Install, if needed, from the wheel
  that ships with this skill: `pip install --no-deps wheel/claudebuilder-*.whl numpy scipy pillow` (the file
  commands need nothing else).

## The rules come from the tool

The user's build rules are versioned on the server. Read them with `generation_rules(kind="builds")` (or
`claudebuilder rules builds`) before the first build of a session and pass `rules_version` to `build_create`,
`build_edit` and `build_generate`; they refuse to run without the current one and return the rules instead.
Never work from a remembered copy.

## The loop

`generation_rules` also returns `way_of_working`, the steps in full. In short:

1. **Brief.** `build_guide("<the user's words>")`: what makes the subject recognisable, proportions, usual mistakes,
   and a finished build of that kind; `build_guide(example="castle", part="gatehouse")` shows how a part of it was made,
   operation by operation. Then `design_brief` with one wish per thing the user asked for, each with a test where one
   fits, and pass its `brief_id` as `brief` to `build_create`. Decide who made this, when, why here, and record it:
   `{"op":"note","key":"story","text":"..."}`.
2. **Plan in numbers.** Main sizes, the front, three material families (main, trim, roof) with a colour reason. On real
   terrain, `build_site_plan` finds plots, routes and the site's own palette first.
3. **Big shapes only.** Bodies, roofs, the lie of the land, each with an `id` and a `role`. Free forms are single
   operations: `loft` (hulls, wings, bodies), `revolve` (towers, domes), `sweep` (ribs, branches, rails), `vault`,
   `cloth`, `terrain`. `build_view`: is the outline already the subject? If not, change the numbers now.
4. **Depth and detail.** `build_components` has ready parts (windows, doors, buttresses, rigging, machines, furniture)
   to use inside operations; vary them. One rich place, calm places around it.
5. **Inside, life, land, ageing**, in that order: rooms and stairs, the things people use, `terrain` and `path` that meet
   the building, trees; last `ruin` and `age`.
6. **Look.** `design_check(ref)`: open every picture, then call it again with your answers and the weakest things you
   see. It measures the wishes, gives points for structure, colour and richness, and shows the figures beside the
   finished example. `references/reading-reports.md` explains the symbols of `build_understand`; read it once.
7. **Repair the weakest thing first** with small `build_edit` calls, aimed with `select` (`"element:roof and >y"`,
   `"room:hall and block:*_planks"`). Each result lists what changed and which findings it introduced or resolved. Not
   sure whether a version is better? `design_compare(a="cap_x@2", b="cap_x@3")` shows both under the same camera. A bad
   edit costs one `build_undo`.
8. **Repeat 6 and 7** until `design_check` says `finished: true` (usually two or three rounds). For an independent read,
   hand the capture_id and the brief to the `build-critic` agent if it is available.
9. **Hand over.** Show the user the picture and the view link and say what was confirmed ("all 9 wishes met, storey 2
   fully reachable, no physics findings") and what was not. `build_handover` collects the evidence for a competition.

`references/worked-example.md` walks one round of steps 6 and 7 on a real text report.

## Checklist for the text report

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
- **Ground and water:** no `foundation_gap` (walls must reach the ground) or `path_crosses_water` (bridge it).
- **Meaning:** a story note, named parts for at least half the blocks, phases where the build has a history,
  annotations for anything a visitor should notice.
- **Real game (when a server jar is set up):** `build_site_check` settles the build onto real terrain, runs the
  game and walks through it; its findings then appear as `realgame` in `build_understand`.

## Showing results

Results carry `view_url`: the hosted site, or a viewer the local server runs on 127.0.0.1. When it is empty
(the result says so in `view`), show the attached render instead and offer `build_export` for a .schem.

## Habits

- Coordinates in every report are absolute and match `build_edit` and `build_inspect`.
- Prefer many small edits with a re-read over one big rewrite.
- Say what you checked, not what you hope.
- Above 4M cells, pass `root` or `min`/`max` to `build_understand` and read the build in parts.
- Placed in game with the Scout mod? Capture the area and `build_verify` it against the plan; `build_materials`
  gives the survival shopping list.
- Long real-server checks take `background=true`; poll `build_job_status` while you keep working.
