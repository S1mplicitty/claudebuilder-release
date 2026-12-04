# Reading ClaudeBuilder reports

All coordinates are absolute: x grows east, y grows up, z grows south. They are the same numbers that
`build_edit`, `build_inspect` and the operations use.

## build_understand

- **summary**: size, storeys, main materials, colour scheme, doors, the reachable share, rule-check counts.
- **storeys**: one entry per level a player stands on indoors. `stand_y` is the player's feet; the floor block
  is one below (`floor_block_y`). `rooms` are connected indoor floor areas with bounds and `reachable`
  (yes / no / partly). `clear_height.min` under 2 means a player cannot stand there; 3 is comfortable.
- **plans**: one text map per storey at feet height. Columns are x (read the two ruler lines downwards: tens on
  top, units below), rows are z (left margin). Symbols:

  | symbol | meaning |
  |---|---|
  | `#` | wall or other solid block |
  | `D` | door |
  | `W` | glass or pane at foot or head height (a window) |
  | `S` | stairs, `_` slab |
  | `H` | ladder, vine or scaffolding |
  | `f` | fence or wall (1.5 high, cannot be stepped over) |
  | `o` | furniture or workstation |
  | `L` | light source |
  | `~` | water or lava |
  | `.` | indoor floor a player reaches from outside |
  | `,` | indoor floor a player **cannot** reach: a sealed room, an attic without stairs |
  | `-` | outside ground reachable without opening a door |
  | space | nothing to stand on (air, or the inside of a wall) |

  "Indoor" means under a roof and only reachable through a door (or not at all). Porches and covered walkways
  count as outside.
- **facades**: each side as the viewer standing there sees it, top row = `top_y`. One letter per material (see
  `facade_legend`; all stair facings of one block count as one letter). Look for: columns that repeat at a fixed
  step (a uniform pattern), a left half that mirrors the right (symmetry), a single letter covering most of a
  wall (a flat, unshaded wall), the base course and roof band.
- **entrances**: every door's lower half, its facing, `leads_outside` (one side is reachable without doors) and
  `reachable`.
- **elements**: the named parts (from op ids, components and tag ops; `e12` for ops without an id) with role,
  room, storey (`storey_guessed` when untagged), type, phase, block count and bounds. **tree** groups them as
  building > storey > room. **notes**, **annotations**, **requirements** (passed / failed and which fail) and
  **open_issues** follow when the build has them. `root` limits the whole report to one selector's part.
- **materials**: block families with shares and their facade letter. **colour**: hue families, the scheme they
  form (monochromatic, analogous, complementary, mixed) and the lightness spread.
- **issues**: the rule checks. Errors break the game or the user's rules; warnings are worth fixing. Common
  ones: `falls` (sand/gravel over air), `unsupported` (torch, plant or carpet with nothing under it),
  `half_missing` (door or bed half), `fluid_spills`, `floating`, `symmetry`, `repetition`, `few_materials`,
  `no_stairs_or_slabs`, `no_weathering`, `box_footprint`, `unreachable_room`.

## realgame

Present once `build_site_check` or `build_simulate` ran (or `claudebuilder understand FILE --realgame report.json`):
what the real game changed (`vanished`, `replaced`, `reshaped`, `spread` with examples), the site and terrain, what
the player walk could not reach, and screenshot paths. `stale: true` means the build changed after that run.

## build_edit result

`changes` says what the edit did: `added`, `removed`, `replaced` (another block), `reshaped` (same block, new
state such as a stair corner or a fence connection), `where` (bounds of all changes), the top block
transitions, and `rule_checks.introduced` / `rule_checks.resolved`. If an edit changed far more than you meant,
or introduced a finding, undo or fix it at once.

## build_edit changes.elements

Per element, in words: `added table (furniture, hall): 9 blocks, 3x1x3 at [1, 1, 1]`, `changed walls (wall):
materials spruce_planks -> birch_planks`, `removed e14 (...)`, size and position changes, tag changes. Read it
after every edit: an element you did not mean to touch showing up here is the first sign of a wrong selector.

## build_handover

`ready` plus a checklist of pass / warn / fail lines with a `fix` for anything not passing, and `gdmc_evidence`:
for adaptability, functionality, narrative and aesthetics the numbers that bear on each (reachable share, beds,
light, storage, story notes, phases, weathered share, distinct blocks, rule findings). Score the categories
yourself from the evidence and the renders; the numbers are evidence, not targets.

## build_look

`sheet` four corners; `cutaway` each storey from above with everything over eye height removed; `xray` the outer
skin peeled off (hidden rooms, stairs and sealed voids show); `section` a cut at x or z; `elements` each part in
its own colour with a legend (check that the parts are what you think they are); `highlight` one selector;
`order` the build version by version.
