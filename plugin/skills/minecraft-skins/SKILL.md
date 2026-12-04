---
name: minecraft-skins
description: Make, read and fix Minecraft player skins with ClaudeBuilder, working from 16x32 text pixel maps with a named colour legend. Use when asked to design, change or critique a Minecraft skin, or when given a skin .png.
---

# Minecraft skins with ClaudeBuilder

A skin is 64x64 pixels you cannot look at directly; `skin_understand` gives you the whole player from the front
and the back as letters, one per colour, with a legend that names each colour.

## Run it

- MCP tools `skin_*` (if missing: `tools_enable(["skin"])`).
- Without MCP: `claudebuilder skin understand skin.png` (`--json` for everything).

## The loop

1. **Describe** the character in a sentence: who, what they wear, two or three colours that carry it.
2. **Make it:** `skin_from_text` with the description, or `skin_generate` with a SkinSpec (resource
   `skin://reference` explains the fields).
3. **Understand it:** `skin_understand`. `references/reading-reports.md` explains the maps.
4. **Check:** the face (rows 0-7, eyes on rows 3-4, symmetric enough to read as a face), each part's main
   colours against the description, the overlay share (hat, jacket, sleeves, pants), contrast between the head
   and the body, and that the back is not a copy of the front.
5. **Fix pixels** with `skin_edit` ops addressed as `part.face` with face-local x right, y down
   (`skin_get` with `faces` shows one face exactly). Read again after each round.
6. **Export** with `skin_export`; `skin_preview_in_game` shows it in Minecraft when the Scout mod is connected.

## Worked example (real output)

Description: "forest ranger with a green hood and brown boots". `skin_from_text` gave `sk_1727ea88@1`, and
`skin_understand` showed the head (front view, rows 0-7):

```
....JNNVNVNJ....      J, N, V = brown (hair)
....JJJJJKKJ....
....EPPPPPPE....      E, P = tan (skin)
....EGGPPGGE....      G = brown #532d17 (brows)
....EXWEEWXE....      W = blue (eyes), X = white
```

Finding: the description asks for a green hood, but rows 0-1 are brown hair and `parts.head` lists no green
and an empty hat overlay. Fix: `skin_edit` with
`{"op":"pixels","part":"hat","face":"front","pixels":[[0,0,"#3f6b2a"], ... rows 0-1, and x 0 and 7 on rows 2-5]}`.
Read again: rows 0-1 are now `JJJJJJJJ` with `J` = green #3f6b2a framing the face, and `parts.head` reads
"brown 48%, tan 41%, green 9%, overlay_front_coverage 0.38". Do the same for the hat's side, top and back
faces so the hood reads from every angle.
