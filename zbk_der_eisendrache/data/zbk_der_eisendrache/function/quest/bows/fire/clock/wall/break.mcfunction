data modify storage zbk_der_eisendrache:fire_quest fixed_broken set value 1b
fill 158 167 -112 158 169 -110 minecraft:air
# Leave substantial broken masonry in the corners instead of a clean square cutout.
setblock 158 169 -112 minecraft:cobblestone_slab[type=top,waterlogged=false]
setblock 158 169 -110 minecraft:mossy_cobblestone_slab[type=top,waterlogged=false]
setblock 158 167 -112 minecraft:mossy_cobblestone_slab[type=bottom,waterlogged=false]
setblock 158 167 -110 minecraft:cobblestone_slab[type=bottom,waterlogged=false]
function zbk_der_eisendrache:quest/bows/fire/clock/display/broken_masonry
particle minecraft:block{block_state:{id:"minecraft:cobblestone"}} 158.0 168.5 -110.5 0.15 0.9 0.9 0.1 45 force
