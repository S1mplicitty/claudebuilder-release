---
name: minecraft-models
description: Make, read and fix animated Custom Player Models (CPM) for Minecraft with ClaudeBuilder, from part silhouettes and sizes in blocks. Use when asked for a creature, costume or player model with ears, tails, wings or other parts, or when given a .cpmproject, .cpmmodel, .bbmodel or .geo.json.
---

# Custom Player Models with ClaudeBuilder

A model is a tree of boxes hung from the vanilla body parts. `design_check` and `cpm_render` show it; `cpm_understand` draws its front and side
silhouettes as letters, one per part, and lists every part's size in blocks and what it hangs from.

## Run it

- MCP tools `cpm_*` (one that is not listed still runs with `tool_run(name, arguments)`).
- Without MCP: `claudebuilder model understand model.cpmproject`, `claudebuilder judge model.cpmproject`.

## The loop

`generation_rules(kind="models")` returns the user's rules, if there are any, and `way_of_working`. In short:

1. **Brief.** `design_brief(kind="model")`: one wish per thing the user asked for, the creature itself with weight 3.
2. **Body plan first:** what stands on what, how many legs and arms, the proportions in blocks (a player is 2 blocks
   tall, the head 0.5).
3. **Make it.** `cpm_catalog` lists the parts and their styles (about 320: ears, horns, tails, wings, shells, weapons,
   machines ...); then `cpm_generate_model` with a `spec`, and `skin` = a skin ref to dress it. A plain `prompt` goes
   through a limited list of words: `request.not_read` names what it left out.
4. **Look.** `design_check(ref)`: open every picture. `cpm_understand` gives the sizes: a centaur's horse body is longer
   than its human torso is tall, every part touches what it hangs from, pairs are really paired, every moving part has
   an animation (`references/reading-reports.md` explains the silhouettes).
5. **Repair the weakest thing** with `cpm_refine_model` and `cpm_add_animation`; `design_compare` shows two versions
   side by side. Repeat until `design_check` says `finished: true`. `cpm_validate` runs CPM's own loader when Java is
   installed.
6. **Deliver** the files it returns; `cpm_install_model` puts the model into the user's game when the Scout mod is
   connected.

## A model that exists already

`cpm_import` opens a `.cpmproject`, a finished `.cpmmodel`, a Blockbench `.bbmodel` or a Bedrock `.geo.json` with its
picture. Read it with `cpm_understand(project)`: the tree of parts with sizes, places and what moves them; with `part` one
part up close, its picture as rows of letters. Change it with `cpm_edit`: move, turn, scale, size, paint, color, copy,
remove, attach, add and animation work on single parts by name (`Tail#2` = the second of that name), and everything
else stays as it was. `cpm_edit` works on generated models too, and its changes survive a later `cpm_refine_model`.

## Worked example (real output)

Prompt: "a centaur archer". `cpm_understand` listed `Body` 0.5 x 0.75 x 0.25 blocks and `Quadruped Barrel`
0.5 x 0.44 x 0.69: the horse body (0.69 long) is shorter than the human torso is tall (0.75), so the side
silhouette reads as a pony with a big rider. Fix: `cpm_refine_model` with
`{"features": {"update": {"quadruped": {"length": 1.4}}}}`. Read again: `Quadruped Barrel` is 0.5 x 0.44 x
1.04 blocks, longer than the torso, and the side silhouette shows the barrel (F) running past the tail root.
