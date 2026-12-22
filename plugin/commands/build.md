---
description: Design a Minecraft build from a brief, then read, check and fix it until it passes
argument-hint: <brief, e.g. "a fisher's hut on a rocky shore, built 1820 from driftwood and cobble">
---
Design this Minecraft build: $ARGUMENTS

Use the minecraft-builds skill and the ClaudeBuilder tools:
1. `generation_rules(kind="builds")`: keep the rules_version, follow `way_of_working`.
2. `build_guide` with the words above, then `design_brief`: a wish per thing that was asked for, the story, the main sizes, three material families.
3. `build_create` with the big shapes only; `build_view`: is the outline already the subject? Then detail, inside, land, ageing with `build_edit`.
4. `design_check`: open every picture, answer it honestly, name the weakest things.
5. Fix the weakest thing first, look again, until it says `finished: true`. Optionally ask the build-critic agent for an independent review.
6. Show the picture and the view link, and say which wishes are met and which are not.
