---
description: Design a Minecraft build from a brief, then read, check and fix it until it passes
argument-hint: <brief, e.g. "a fisher's hut on a rocky shore, built 1820 from driftwood and cobble">
---
Design this Minecraft build: $ARGUMENTS

Use the minecraft-builds skill and the ClaudeBuilder tools:
1. `generation_rules(kind="builds")`, keep the rules_version.
2. Story in one or two sentences, then a text plan (footprint, storeys, roof line, 3-5 material families with a colour reason, doors, stairs, what breaks the symmetry).
3. `build_create`, then `build_understand`. Go through the skill's checklist and list findings with coordinates.
4. Fix with small `build_edit` calls; each result lists what changed and which findings it introduced or resolved.
5. Repeat until the checklist passes. Optionally ask the build-critic agent for an independent review.
6. Show the render and the view link, and quote what the report confirms.
