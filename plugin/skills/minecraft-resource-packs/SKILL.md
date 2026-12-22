---
name: minecraft-resource-packs
description: Make, read and fix Minecraft Java resource packs (block and item textures) with ClaudeBuilder, from one consistent style, and export a ready-to-install zip. Use when asked for textures, a texture pack or resource pack, or to restyle blocks.
---

# Minecraft resource packs with ClaudeBuilder

A pack is one **style** (palette ramps + settings) and one small **program** per texture (a recipe chosen from
the texture's name, plus ops). Every pixel is a named palette step such as `stone.2`, so you can read a 16x16
texture as letters, reason about it, and change one thing without repainting it.

## Run it

- MCP tools `pack_*` and `texture_*` (if missing: `tools_enable(["texture"])`); resource `pack://reference`
  has themes, style keys, ramps, recipes and every op.
- Without MCP: `claudebuilder pack create|understand|edit|critique|export ...` (`claudebuilder pack --help`).

## The loop

1. **Agree the look** in a sentence: theme (vanilla, medieval, pastel, dark_fantasy, desert, clean),
   resolution (16/32/64), the two or three colours that carry it, and the Minecraft versions it must load in.
2. **Create:** `pack_create(name, theme, textures=["all"], min_version, max_version, style={"materials": {...}})`.
   `textures` can be narrower: `"planks"`, `"block:stone_bricks"`, ids, or a regex. For a build, create the pack
   and then read `pack_understand(capture_id=...)` to see which of its blocks are still vanilla.
3. **Read:** `pack_understand` (coverage, palette, findings) and `pack_critique`. Look at the block cubes.
4. **Change the whole pack** with `pack_style` (theme, contrast, noise, outline, `materials` base colours).
   Every texture re-renders from its program, so the pack stays consistent. Prefer this over per-texture edits.
5. **Change one texture:** `texture_understand` first (grid, legend, program, metrics, vanilla comparison), then
   `texture_generate` (another recipe, params or seed) or `texture_edit` (ops). Read it again after.
6. **Fix findings:** `pack_critique(apply=["seam", "flat", ...])` appends the ready fixes.
7. **Check on a real build:** `pack_preview_build(ref, capture_id)`. Textures that look fine alone can clash
   on a wall.
8. **Export:** `pack_export` validates and writes the zip (pack.mcmeta for the version range, pack.png,
   animations, variant blockstates). Tell the user to drop it into `.minecraft/resourcepacks`.

## Rules that matter

- Biome-tinted textures (grass top, leaves, water, vines) must stay greyscale: the game multiplies them by the
  biome colour. Use the grey ramps (`grass`, `foliage`, `water`, `<wood>_leaves`); the critique flags colour.
- Full-block faces must tile. Recipes tile by construction; after hand edits run `tileable` or check the
  seam score in `texture_understand` (`metrics.seam`, above 1.3 shows).
- Keep a block and its neighbours apart: planks vs log, stone vs cobblestone (`reads_same` finding).
- Animated textures keep vanilla frame counts; edit frames with `frames`, `scroll`, `pulse`, `flicker`, `flow`.

## Worked example (real output)

`pack_create("Ex", "medieval", ["block/oak_planks", ...])`, then `texture_understand(ref, "oak_planks")`:

```
aabaaaaaaaaaaaaa      a = oak.2, b = oak.0 (seams), c = oak.1, d = oak.3, e = oak.4
ccbccccaaccccccc
ccbccccccccccccc
bbbbbbbbbbbbbbbb      row 3: the dark seam under the first board
adddddbddddddddd
eeeeeebeeeddddde
```

`metrics`: contrast 0.32, 5 shades, all on the `oak` ramp, seam x 0.07 / y 0.5 (tiles cleanly).
`vanilla.reads`: "11% darker, less saturated than vanilla" (the medieval theme). To warm only the wood:
`pack_style(ref, {"materials": {"oak": "#a8783f"}})`. To break the joint at x=2 on the first board:
`texture_edit(ref, "oak_planks", [{"op": "pixels", "pixels": [[2,0,"oak.2"],[2,1,"oak.1"],[2,2,"oak.1"]]}])`
and read again.

`references/reading-reports.md` explains every field.
