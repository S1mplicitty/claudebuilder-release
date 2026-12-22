# Reading pack and texture reports

## texture_understand
- `grid.rows`: the texture as letters, x right, y down from `grid.origin`; `.` is clear. Above 32 px each
  letter covers `grid.step` x `grid.step` pixels; pass `region: [x, y, w, h]` for exact pixels.
- `grid.legend`: letter -> `color` (`ramp.level`, or `#hex` for a raw colour, plus ` a0.45` for partial alpha),
  `hex` as drawn, `pixels` count.
- `recipe`, `params`, `seed`, `program` (the recipe's ops), `own_ops` (edits after the recipe).
- `metrics`: `L_mean` / `L_sd` (OKLab lightness 0-1), `contrast` (95th-5th percentile of lightness),
  `chroma`, `detail` (mean jump between neighbours), `shades_used`, `ramps`, `off_palette_share`,
  `seam` (edge jump against the strongest inside line; above 1.3 shows when tiled), `frames`.
- `vanilla`: average colour of the vanilla texture with the same name, this one's, and how it reads.
- `used_by`: blocks that use the texture; `tint`: grass / foliage / water when the game tints it.
- `findings`: critique items for this texture, each with `fix` ops when there is one.

## pack_understand
- `style` and `theme_about`; `pack_mcmeta` as it will be written.
- `coverage`: textures in the pack, catalog totals, counts by recipe and by source (recipe, edit, import),
  animated count, variants.
- `palette`: each ramp's shades (dark to light) and how many textures use it.
- `build_coverage` (with capture_id): blocks of the build the pack covers and those still vanilla.
- `findings_summary`, `worst`, `stats.contrast_median_by_recipe`.

## Finding codes
seam, flat, busy, off_palette, tint_colour, reads_same, generic (made by the fallback recipe), imported,
far_from_vanilla, broken (the program fails).
