# Build operations (build_create / build_edit / claudebuilder create|edit)

Operations (coordinates x=east, y=up, z=south; boxes are inclusive; block ids like "stone_bricks",
"oak_stairs[facing=east,half=bottom]", "air"):
  {"op":"fill","from":[x,y,z],"to":[x,y,z],"block":B}          solid box (also "clear" = fill with air)
  {"op":"walls","from":..,"to":..,"block":B}                   the four side walls of a box
  {"op":"hollow","from":..,"to":..,"block":B,"inner":"air"}     shell: walls + floor + ceiling
  {"op":"set","at":[x,y,z],"block":B}   {"op":"blocks","list":[[x,y,z,B],...]}
  {"op":"line","from":..,"to":..,"block":B,"radius":0}
  {"op":"sphere"|"dome"|"ellipsoid","center":[x,y,z],"radius":r or [rx,ry,rz],"block":B,"hollow":false,"thickness":1}
  {"op":"cylinder"|"cone","base":[x,y,z],"radius":r,"height":h,"axis":"y","block":B,"hollow":false}
  {"op":"roof","from":[x1,y,z1],"to":[x2,y,z2],"style":"gable"|"hip"|"flat","block":"spruce_stairs",
      "fill":"spruce_planks","ridge":"spruce_slab","axis":"x"|"z"}     y = eave height; stairs face outward
  {"op":"layers","at":[x,y,z],"key":{"#":"stone_bricks","g":"glass_pane"},"layers":[["###","#g#"], ...]}
      ASCII stamp: one entry per y layer (bottom first), rows are z, characters are x; space/"." = skip
  {"op":"replace","from":..,"to":..,"match":B1,"block":B2}
  {"op":"copy"|"repeat","from":..,"to":..,"offset":[dx,dy,dz],"times":n}   stamp copies (e.g. a window bay)
  {"op":"move","from":..,"to":..,"offset":[dx,dy,dz]}
  {"op":"mirror","from":..,"to":..,"axis":"x"|"y"|"z","about":c}   reflect across plane axis=c (stairs/doors flip)
  {"op":"brush","path":[[x,y,z],...],"radius":2,"block":B,"shape":"sphere"|"disc"}   dabs along a path (moss, ivy, erosion)
  {"op":"component","name":"tower"|"window_bay"|"arch"|"stair_run"|"bridge"|"chimney"|<yours>,"at":[x,y,z],
      "params":{...},"preset":"..."}                          parametric part (build_components lists parameters)
  {"op":"script","code":"for i in range(20): put(i, i//2, 0, 'stone')"}   sandboxed Python: put get noise rand math

NAMED PARTS. Any op may carry "id" (element name; reusing an id extends that element), "role", "room", "storey",
"building", "type", "purpose", "phase", "tags". Every block remembers its element, so later ops and tools can
aim at parts by meaning. Copies keep the element of what they copy. Untagged ops get automatic ids (e12).
  {"op":"tag","select":S,"id":"kitchen","role":"room"}         name parts that already exist (imports, old ops)
  {"op":"define_type","name":"win_a","fields":{"block":"glass_pane"},"role":"window"}  then ops with "type":"win_a"
  {"op":"retype","name":"win_a","fields":{"block":"tinted_glass"}}  restyles every instance of the type
  {"op":"note","key":"story","text":"why it exists"}   {"op":"annotate","at":[x,y,z],"text":"servant stairs"}
  {"op":"define_component","name":"bay","params":{"w":{"default":3,"min":1,"max":9}},"ops":[... "$w", "${w-1}" ...]}

AIMING AND VARIETY (on any op):
  "select": S   only cells of a selector: element:ID role:X room:X storey:N type:X phase:X tag:X block:NAME
                (globs: block:*_planks), box:x1,y1,z1,x2,y2,z2, face:north|south|east|west|up|down, #exposed,
                last (what the previous op wrote), all; join with and / or / not / except / ( ); "<S> and >y"
                keeps the top layer (<y bottom, >x <x >z <z). Without from/to the op covers the selection, and
                without an id it restyles (cells keep their element).
  "where": M    WorldEdit-style mask, space = AND: air, stone,cobblestone (any of), !X (not), >X (on top of X),
                <X (under X), ~X (next to X), #existing #solid #air #liquid #terrain #exposed, %30 (30% at random),
                =y<70 (expression of x y z), sel:<selector>.  "seed": n makes random choices repeatable.
  block patterns wherever a block goes: "70%cobblestone,30%mossy_cobblestone" (weighted random),
                {"gradient":["stone","andesite","cobblestone"],"axis":"y"|"x"|"z"|"radial","noise":0.3},
                {"blob":["dirt","coarse_dirt","podzol"],"size":4}. Shaped blocks keep their state (stairs stay stairs).
  {"op":"retheme","swap":{"oak":"spruce","cobblestone":"stone_brick"}, "select":..}  every shape of a material
  {"op":"shade","ramp":["smooth_stone","stone","andesite","cobblestone"],"select":..,"sun":[1,2,1]}
                ramp blocks (light first) darken where enclosed or out of the sun

Ops apply in order; later ops overwrite earlier ones. Afterwards fences, glass panes, iron bars, walls and stairs
take their connections and corner shapes from their neighbours, as in game (write plain "oak_fence" or
"stone_brick_wall"). The result includes rule_checks: blocks that would fall or drop in game, water that would flow,
symmetry, repetition, too few materials; fix errors with build_edit (full list: build_check_rules). Every version
is kept: build_undo reverts an edit, build_diff says what changed per element.
