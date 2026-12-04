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
Ops apply in order; later ops overwrite earlier ones. Afterwards fences, glass panes, iron bars, walls and stairs
take their connections and corner shapes from their neighbours, as in game (write plain "oak_fence" or
"stone_brick_wall"). The result includes rule_checks: blocks that would fall or drop in game, water that would flow,
symmetry, repetition, too few materials; fix errors with build_edit (full list: build_check_rules).
