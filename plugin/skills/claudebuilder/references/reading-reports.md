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
- **materials**: block families with shares and their facade letter. **colour**: hue families, the scheme they
  form (monochromatic, analogous, complementary, mixed) and the lightness spread.
- **issues**: the rule checks. Errors break the game or the user's rules; warnings are worth fixing. Common
  ones: `falls` (sand/gravel over air), `unsupported` (torch, plant or carpet with nothing under it),
  `half_missing` (door or bed half), `fluid_spills`, `floating`, `symmetry`, `repetition`, `few_materials`,
  `no_stairs_or_slabs`, `no_weathering`, `box_footprint`, `unreachable_room`.

## build_edit result

`changes` says what the edit did: `added`, `removed`, `replaced` (another block), `reshaped` (same block, new
state such as a stair corner or a fence connection), `where` (bounds of all changes), the top block
transitions, and `rule_checks.introduced` / `rule_checks.resolved`. If an edit changed far more than you meant,
or introduced a finding, undo or fix it at once.

## skin_understand

`front` and `back` are 16x32 pictures (14x32 for slim arms) with the overlay drawn over the base. Rows 0-7 are
the head, 8-19 the body and arms, 20-31 the legs. On the front view the player's right arm and leg are on your
left. Letters map to colours in `legend` (hex and a colour name); `.` is transparent. `parts` gives each body
part's main colours and how much of it is covered by the 3D overlay (hat, jacket, sleeves, pants).

## cpm_understand

`silhouette.front` and `silhouette.side` draw the standing model, one letter per part (`legend`), nearest
surface on top; one character is `cell_px` pixels (16 px = 1 block). `parts` lists every box with its size in
blocks and the vanilla body part it hangs from. Hidden vanilla parts are named in the summary.
