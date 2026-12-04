---
description: Review a Minecraft build (an id or a .schem/.litematic/.nbt file) against the rules and fix it
argument-hint: <capture_id or path to a build file>
---
Review and fix this build: $ARGUMENTS

If it is a file path, `build_import` it first (or, without MCP tools, use `claudebuilder understand FILE` and `claudebuilder edit FILE --ops ops.json`).
Then: `build_understand` and `build_check_rules`, list concrete findings with coordinates, fix them with small `build_edit` calls, re-read after each round, and report what changed and what the final report confirms.
