# Build operations (build_create / build_edit / claudebuilder create|edit)

Operations: x=east, y=up, z=south, boxes inclusive, applied in order. Block ids like "stone_bricks",
"oak_stairs[facing=east,half=bottom]", "air" (all of vanilla up to 26.3; unknown ids are refused with suggestions).

BOXES AND LINES
  {"op":"fill","from":[x,y,z],"to":[x,y,z],"block":B}          solid box ("clear" = fill with air)
  {"op":"walls","from":..,"to":..,"block":B}                   the four side walls of a box
  {"op":"hollow","from":..,"to":..,"block":B,"inner":"air"}     walls, floor and ceiling
  {"op":"set","at":[x,y,z],"block":B}   {"op":"blocks","list":[[x,y,z,B],...]}
  {"op":"line","from":..,"to":..,"block":B,"radius":0}
  {"op":"sphere"|"dome"|"ellipsoid","center":[x,y,z],"radius":r or [rx,ry,rz],"block":B,"hollow":false,"thickness":1}
  {"op":"cylinder"|"cone","base":[x,y,z],"radius":r,"height":h,"axis":"y","block":B,"hollow":false}
      "smooth":true on these five rounds the steps with stairs and slabs
  {"op":"layers","at":[x,y,z],"key":{"#":"stone_bricks","g":"glass_pane"},"layers":[["###","#g#"], ...]}
      ASCII stamp: one entry per y layer (bottom first), rows are z, characters are x; space and "." skip
  {"op":"replace","from":..,"to":..,"match":B1,"block":B2}   B1 "spruce_stairs" matches every state of it, "oak_stairs[half=top]"
      only those, "*_planks" and "stone|andesite" work; B2 without [state] keeps the shape of stairs, slabs and logs
  {"op":"copy"|"repeat","from":..,"to":..,"offset":[dx,dy,dz],"times":n}   {"op":"move","from":..,"to":..,"offset":[..]}
  {"op":"mirror","from":..,"to":..,"axis":"x"|"y"|"z","about":c}   reflects across the plane axis=c, stairs and doors flip
  {"op":"brush","path":[[x,y,z],...],"radius":2,"block":B,"shape":"sphere"|"disc"}
  {"op":"hang","at":[x,y,z] or [[x,y,z],...],"block":"lantern","chain":2}   lanterns, bells, baskets under the first block above
      each point; no need to know how high the ceiling or the eaves are

ROOFS   {"op":"roof","from":[x1,y,z1],"to":[x2,y,z2],"block":"spruce_stairs", ...}
y = the row of the eaves (one above the wall), from/to = the outside of the walls.
  style      gable, hip, flat | half_hip, irimoya (hip with a small gable on top, Japanese), pyramid, shed, gambrel, mansard, barrel
  pitch      height per block of depth: 0.4 flat Italian roof, 1 = 45 degrees, 1.6 steep Gothic or Nordic, 3 needle
  curve      -1..1: above 0 shallow at the eaves and steep at the top (pagoda, bell roof), below 0 bulging (thatch, mansard)
  profile    [[distance from the edge, height],...] any outline of your own
  overhang   blocks beyond the walls; upturn = how far the corners rise (pagoda 1-3)
  axis       "x" or "z", the direction of the ridge; high_side for shed roofs
  fill       block of the gable walls; ridge = block along the top, e.g. "dark_oak_slab"; thickness 1-6
  dormers    [{"side":"south","at":4,"width":3,"height":3,"pitch":1.2,"set_back":1,"wall":"white_terracotta","window":"glass_pane"}]
Example, temple roof: {"op":"roof","from":[0,8,0],"to":[14,8,10],"style":"irimoya","pitch":0.8,"curve":0.6,"overhang":3,"upturn":2,
  "block":"dark_prismarine_stairs","fill":"red_terracotta","ridge":"polished_blackstone"}
Two wings: build the lower roof first, then the main one across it. Without pitch, curve, overhang... the plain 45 degree roof is made.

FREE FORMS   every edge gets the stair or slab that fits best; "smooth":false = full blocks; block "air" cuts the form out.
  spire    {"op":"spire","base":[x,y,z],"radius":5,"height":18,"curve":C,"sides":8,"block":B,"ribs":B2,"finial":["lightning_rod"]}
           C = straight, flared (witch hat, church), bell, bulged, onion, dome, pointed_dome; sides 0 = round, 4, 6, 8
  revolve  {"op":"revolve","base":..,"profile":[[radius,height],...],"block":B,"hollow":true,"sides":0}   vases, towers, domes, bells
  loft     {"op":"loft","path":[[x,y,z],...],"sections":[[place 0..1,width,height],...],"shape":S,"block":B,...}
           S = ellipse (bodies, necks, trunks), box, hull (deck at the path, keel below), vault and pointed (halls, tunnels)
           on a path that goes straight up (piers, legs, chimneys; ellipse or box) width runs along x and height along z
           hollow, thickness, inner, round (2 = ellipse, 4 = nearly square), deck, deck_drop, rim (hulls and vaults), round_ends
           a hollow vault or pointed hall is open at both ends, other hollow bodies are closed; "ends":"open"|"closed" changes that
           ship: {"op":"loft","shape":"hull","path":[[0,9,0],[0,5,25],[0,10,50]],"sections":[[0,8,8],[0.4,14,11],[1,1,8]],"hollow":true,
                  "inner":"air","deck":"birch_planks","rim":"dark_oak_slab","block":"70%spruce_planks,30%dark_oak_planks"}
  curve    {"op":"curve","points":[[x,y,z],...],"block":"spruce_log","radius":[1.5,0.3],"sag":3}   thin without radius: ropes ("chain"),
           rails, garlands; with radius: branches, horns, tails. Logs and chains follow the direction. "curve":false = straight pieces
  cloth    {"op":"cloth","corners":[a,b,c,d],"block":"white_wool","belly":[0,0,5],"torn":0.3,"stripes":["red_wool","white_wool"]}
           sheet between 3 or 4 corners, bulging by belly: sails, awnings, tents, flags, wings
           a lying sheet is half a block thick (slabs); "thin":false makes it full blocks
  arch     {"op":"arch","at":[x,y,z],"width":3,"height":6,"style":S,"depth":2,"facing":"south","block":ring,"ring":1,"fill":"air"}
           at = middle of its foot; S = round, pointed, lancet, segmental, horseshoe, ogee, flat; recess = where the glass sits
  soften   {"op":"soften","select":"element:rock"}   rounds the steps of full blocks that are already there
Think in bodies: a dragon is a loft for body and neck, curves for horns and legs, cloth for wings. A tree is curves plus blobs of leaves.

LAND   terrain never covers what stands: build first, then lay the ground, it meets the foot of the walls by itself.
  terrain  {"op":"terrain","center":[x,z],"size":[w,l],"y":0,"kind":K,"seed":1}   or "from":[x,z],"to":[x,z] for a rectangle
           K = meadow, hills, mountain, snow, desert, beach, forest, swamp, rock, volcanic
           relief   height of the hills in blocks; scale = their width; heights [[x,z,y],...] = points the ground must reach
           water    level of the sea around it (edge runs under water); edge = shore, slope, cliff (with depth) or none
           river    {"points":[[x,z],...],"width":6,"depth":3,"y":level}
           flat     [{"from":[x,z],"to":[x,z],"y":0}] level places for squares and later buildings
           top, soil, rock, shore, flora   your own blocks (lists); plants 0..1 how densely it grows
  path     {"op":"path","points":[[x,z],...],"width":3,"block":["dirt_path","gravel"],"step":"cobblestone","ragged":0.9}
           lies on the ground, cuts into slopes, puts stairs where it climbs
  trees    component "tree" with "leaves":"autumn" for red, orange and yellow crowns, "bare" for winter
  scatter  {"op":"scatter","of":["fern","short_grass"],"density":0.15,"cluster":6,"center":[x,z],"radius":20}
           of may hold components: [{"name":"tree","params":{"kind":"birch"}},{"name":"boulder"}] with "apart":7,"count":12,"clear":4;
           on = only on these blocks
  heights  in any operation a height may be "ground", "ground+3" or "ground-1": the first free block above the land at that spot.
           Order that works: the building, terrain, paths, then everything small on "ground" (trees, lamps, fences, carts, people's
           things), then age. What would stand beyond the edge of the land is left out and told.

AGEING AND COLOUR
  {"op":"age","amount":1,"growth":0.3,"seed":3}   marks appear where they belong: moss at the foot of walls and under dripping edges,
      cracks on corners, worn steps, darker wood, green copper, a few vines. amount 0.5 kept well, 1 lived in, 2 old, 3 ruin.
      Do it once, near the end, on the whole build or a selection ("select":"role:wall"). Patches need plain walls: do not mix the
      same stones in with a pattern first.
  {"op":"ruin","select":"element:hall","amount":0.4,"toward":"south","rubble":0.5,"seed":2}   collapse: walls end in a ragged line, roofs
      fall in, nothing stays hanging, rubble lies where it fell. Build the whole thing first, ruin it, then age it (amount 2). toward =
      the side that fell ("south", "north-east", [x,z]). amount 0 only takes away what hangs loose, e.g. after cutting with "air"
  {"op":"shade","ramp":["smooth_stone","stone","andesite","cobblestone"],"select":..,"sun":[1,2,1]}
      blocks of the ramp (light first) get darker where they are enclosed or out of the sun
  {"op":"retheme","swap":{"oak":"spruce","cobblestone":"stone_brick"},"select":..}   every shape of a material

TURNING
  {"op":"rotate","select":"element:ship","turns":1}   quarter turns clockwise from above; doors, stairs, rails, signs turn along
  {"op":"rotate","select":"element:ship","angle":25}   any angle, so that not everything stands on the grid (ships, streets, ruins)
      about [x,z] = pivot (default the middle), offset [dx,dy,dz], keep true = leave the original and turn a copy
  Name the part when you build it ("id":"ship" on its ops, or {"op":"tag","from":..,"to":..,"id":"ship"}), then turn the name.

COMPONENTS   {"op":"component","name":N,"at":[x,y,z],"facing":"north","params":{...},"preset":P}
Ready parts, each in several styles; build_components(name="window") shows a part in pictures with its parameters. They look south
(+z) unless turned by facing or turn.
  Simple: window_bay, arch, tower, stair_run, bridge, chimney
  Openings: window, portal
  Walls and structure: buttress, column, balcony, turret, battlements, timber_wall
  Fire and smoke: chimney_stack, fireplace
  Stairs: spiral_stairs
  Street: lamp_post, market_stall, bench, cart, cargo, well, fountain, signpost, statue, flag, tent
  Yard and garden: woodpile, garden_bed, fence_line, gateway
  Nature: tree, bush, boulder, giant_mushroom, fallen_log
  On the water: boat, jetty
  Machines: crane, waterwheel, windmill_sails
  Furniture: table_set, bed_set, shelves, kitchen, desk, sofa, throne, chandelier
Repeating the same part in the same size makes a build look stamped: change params, seed and turn, and leave some out.
Your own: {"op":"define_component","name":"bay","params":{"w":{"default":3,"min":1,"max":9}},
  "ops":[{"op":"fill","from":[0,0,0],"to":["${w-1}",3,0],"block":"glass_pane"}, ...],"scope":"library"}
  "$w" or "${w*2+1}" are replaced; coordinates are relative to at; scope library keeps it for other builds.

NAMES AND AIMING (on any op)
  "id" names the element (the same id again extends it), also "role", "room", "storey", "building", "type", "phase", "tags".
  Every block remembers its element, so later ops and tools aim by meaning. Copies keep the element of what they copy.
  {"op":"tag","select":S,"id":"kitchen","role":"room"}         names parts that already exist
  {"op":"define_type","name":"win_a","fields":{"block":"glass_pane"},"role":"window"}  then ops with "type":"win_a"
  {"op":"retype","name":"win_a","fields":{"block":"tinted_glass"}}  restyles every instance
  {"op":"note","key":"story","text":"why it exists"}   {"op":"annotate","at":[x,y,z],"text":"servant stairs"}
  {"op":"note","key":"front","text":"south"}   the side the pictures and the presentation start from
  "tags":["floating"] on what is meant to hang in the air (crystals, a sky island), or the checks report it
  "select": S   only cells of a selector: element:ID role:X room:X storey:N type:X phase:X tag:X block:NAME (globs: block:*_planks),
                box:x1,y1,z1,x2,y2,z2, face:north|south|east|west|up|down, #exposed, last (what the previous op wrote), all;
                join with and / or / not / except / ( ); "<S> and >y" keeps the top layer (<y bottom, >x <x >z <z).
                Without from/to the op covers the selection, and without an id the cells keep their element.
  "where": M    mask, space = AND: air, stone,cobblestone (any of), !X (not), >X (on top of X), <X (under X), ~X (next to X),
                #existing #solid #air #liquid #terrain #exposed, %30 (30% at random), =y<70 (expression of x y z), sel:<selector>
  "seed": n     makes random choices repeatable
  block patterns wherever a block goes: "70%cobblestone,30%mossy_cobblestone", {"gradient":["stone","andesite","cobblestone"],
                "axis":"y"|"x"|"z"|"radial","noise":0.3}, {"blob":["dirt","coarse_dirt","podzol"],"size":4}. Stairs stay stairs.

SCRIPT   {"op":"script","code":"for i in range(20): put(i, i//2, 0, 'stone')"}
Sandboxed Python with put(x,y,z,block), get(x,y,z), noise, rand and math; print goes to the notes. For patterns no other op makes.
Servers on the internet have it switched off.
