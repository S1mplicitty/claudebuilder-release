---
description: Make an animated Custom Player Model (CPM) and check its proportions and animations
argument-hint: <prompt, e.g. "a centaur with a braided tail"> [skin ref]
---
Make a Custom Player Model: $ARGUMENTS

Use the minecraft-models skill: `cpm_catalog`, `cpm_generate_model` with the prompt (and the skin ref if one was given), then `cpm_understand`; check proportions, attachment and animations against the prompt; fix with `cpm_refine_model` / `cpm_add_animation` and read again.
