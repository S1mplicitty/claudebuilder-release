---
name: minecraft-models
description: Make, read and fix animated Custom Player Models (CPM) for Minecraft with ClaudeBuilder, from part silhouettes and sizes in blocks. Use when asked for a creature, costume or player model with ears, tails, wings or other parts, or when given a .cpmproject.
---

# Custom Player Models with ClaudeBuilder

A model is a tree of boxes hung from the vanilla body parts. `cpm_understand` draws its front and side
silhouettes as letters, one per part, and lists every part's size in blocks and what it hangs from.

## Run it

- MCP tools `cpm_*` (if missing: `tools_enable(["model"])`).
- Without MCP: `claudebuilder model understand model.cpmproject`.

## The loop

1. **Body plan first:** what stands on what, how many legs and arms, the proportions in blocks (a player is 2
   blocks tall, the head 0.5).
2. **Make it:** `cpm_catalog`, then `cpm_generate_model` with `prompt` (and `skin` = a skin ref to dress it).
3. **Understand it:** `cpm_understand`. `references/reading-reports.md` explains the silhouettes.
4. **Check** against the prompt: proportions (a centaur's horse body longer than its human torso is tall),
   every part touches what it hangs from (no gaps in the silhouettes), symmetric pairs really paired, hidden
   vanilla parts intended, every moving part animated.
5. **Fix** with `cpm_refine_model` and `cpm_add_animation`; read again. `cpm_validate` runs CPM's own loader
   when Java is installed.
6. **Deliver** the files it returns; `cpm_install_model` puts the model into the user's game when the Scout mod
   is connected.

## Worked example (real output)

Prompt: "a centaur archer". `cpm_understand` listed `Body` 0.5 x 0.75 x 0.25 blocks and `Quadruped Barrel`
0.5 x 0.44 x 0.69: the horse body (0.69 long) is shorter than the human torso is tall (0.75), so the side
silhouette reads as a pony with a big rider. Fix: `cpm_refine_model` with
`{"features": {"update": {"quadruped": {"length": 1.4}}}}`. Read again: `Quadruped Barrel` is 0.5 x 0.44 x
1.04 blocks, longer than the torso, and the side silhouette shows the barrel (F) running past the tail root.
