---
description: Make an animated Custom Player Model (CPM) and check its proportions and animations
argument-hint: <prompt, e.g. "a centaur with a braided tail"> [skin ref]
---
Make a Custom Player Model: $ARGUMENTS

Use the minecraft-models skill: `design_brief` (kind model), `cpm_catalog`, `cpm_generate_model` with a spec (and the skin ref if one was given), then `design_check`: open every picture and answer it; fix proportions, attachment and animations with `cpm_refine_model` / `cpm_add_animation` and look again until it says `finished: true`.
