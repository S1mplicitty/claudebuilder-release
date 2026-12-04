# One round of the loop, on real reports

Brief: "a fisher's hut, spruce on a cobble footing, with a chimney". First `build_create` (or
`claudebuilder create`) placed a 7x6 cobble floor at y=0, hollow spruce walls y=1-3, a spruce slab roof at y=4,
a door at x=3 z=0 and a chimney of two sand blocks at x=5 z=3 y=4-5. `build_understand` said:

```
hut: 7 x 6 blocks, 5 tall. 1 storey a player stands on (y=1) ... 1 door, 0 to the outside.
A player walking in from outside reaches 0% of the roofed floor. Rule checks: 3 errors, 3 warnings.

Plan, storey 1 (y=1):
      0123456
    0 ###D###
    1 #,,,,,#
    2 #,,,,,#
    ...
    5 #######

  - [error] falls: 1 sand ... will fall ... at [[5, 4, 3]]
  - [error] symmetry: 97% mirror-symmetric across x=3
  - [error] few_materials: only 5 different blocks
  - [warning] box_footprint: the footprint is a plain 7x6 rectangle
  - [warning] unreachable_room: 21 standing spots under a roof at y=1 cannot be reached on foot from outside
```

Reading it:

- Every floor cell is `,` and the door does not lead outside, although the door exists. The plan shows no `-`
  around the hut: there is no ground outside, so a player has nowhere to stand in front of the door.
- The chimney is sand over the room's air at (5, 3, 3): it falls the moment the build is placed.
- The rest (symmetry, materials, footprint) are rule findings the story can fix: a porch, a lean-to, mixed wood.

The edit (`build_edit` / `claudebuilder edit hut.schem --ops fix.json`):

```json
[{"op":"box","from":[-2,-1,-3],"to":[8,-1,7],"block":"dirt"},
 {"op":"box","from":[-2,0,-3],"to":[8,0,-1],"block":"grass_block"},
 {"op":"box","from":[2,0,-2],"to":[4,0,-1],"block":"cobblestone_slab[type=top]"},
 {"op":"box","from":[5,4,3],"to":[5,5,3],"block":"mossy_cobblestone"}]
```

The edit result:

```
changes: added 154, removed 0, replaced 2, reshaped 0; where {'min': [-2, -1, -3], 'max': [8, 5, 7]}
  resolved: falls, few_materials, box_footprint, unreachable_room
rule checks: 1 error (symmetry 96% across x=3); walk: reachable_share 1.0
```

and the plan now has `-` ground in front of the door and `.` floor inside: every room reachable. The one
remaining error is the mirror symmetry, so the next round moves the door off-centre and adds a lean-to on one
side, then reads again.
