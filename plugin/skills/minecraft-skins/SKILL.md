---
name: minecraft-skins
description: Make, read and fix Minecraft player skins with ClaudeBuilder, working from 16x32 text pixel maps with a named colour legend. Use when asked to design, change or critique a Minecraft skin, or when given a skin .png.
---

# Minecraft skins with ClaudeBuilder

Two senses: `design_check` and `skin_render` give large pictures of the figure, `skin_understand` gives the whole player
from the front and the back as letters, one per colour, with a legend that names each colour.

## Run it

- MCP tools `skin_*` (one that is not listed still runs with `tool_run(name, arguments)`).
- Without MCP: `claudebuilder skin understand skin.png` (`--json` for everything), `claudebuilder judge skin.png`.

## The loop

`generation_rules(kind="skins")` returns the user's rules, if there are any, and `way_of_working`. In short:

1. **Brief.** `design_brief(kind="skin")`: who, what they wear, two or three colours that carry the figure, one wish per
   thing the user asked for.
2. **Make it.** `skin_generate` with a SkinSpec: `skin_library` lists the clothes, hair and accessories (coats, robes,
   armour, aprons, hats, beards ...), resource `skin://reference` the fields. `skin_from_text` is a quick start for plain
   descriptions: `request.not_read` names the wishes it left out, and it declines what it knows nothing of.
3. **Big shapes first:** the silhouette of the overlay (hood, hat, hem), the three main colour areas, light against dark
   between head and body. Then folds, seams, trim, wear.
4. **Look.** `design_check(ref)`: open every picture and answer it. Check the face (rows 0-7, eyes on rows 3-4), that
   the back is not a copy of the front, and that the figure is readable from ten blocks away.
5. **Repair the weakest thing** with `skin_edit` ops addressed as `part.face` with face-local x right, y down
   (`skin_get` with `faces` shows one face exactly). `design_compare(a="sk_x@1", b="sk_x@2")` shows two versions side by
   side. Repeat until `design_check` says `finished: true`.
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
