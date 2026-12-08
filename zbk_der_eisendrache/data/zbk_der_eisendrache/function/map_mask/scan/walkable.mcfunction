# Mask clearance deliberately treats invisible map boundaries as solid.
execute if block ~ ~ ~ minecraft:barrier run return 0
execute if block ~ ~ ~ minecraft:light run return 0
execute if block ~ ~1 ~ minecraft:barrier run return 0
execute if block ~ ~1 ~ minecraft:light run return 0
execute if block ~ ~2 ~ minecraft:barrier run return 0
execute if block ~ ~2 ~ minecraft:light run return 0
execute if block ~ ~ ~ #zbk:raycast_pass unless block ~ ~ ~ #minecraft:slabs unless block ~ ~ ~ #minecraft:stairs run return 0
execute if block ~ ~ ~ #minecraft:doors run return 0
execute if block ~ ~ ~ #minecraft:fences run return 0
execute if block ~ ~ ~ #minecraft:walls run return 0
execute if block ~ ~ ~ #minecraft:fence_gates run return 0
execute unless block ~ ~1 ~ #zbk_der_eisendrache:map_mask_clearance run return 0
execute unless block ~ ~2 ~ #zbk_der_eisendrache:map_mask_clearance run return 0
execute if block ~ ~1 ~ minecraft:water run return 0
execute if block ~ ~1 ~ minecraft:lava run return 0
execute if block ~ ~2 ~ minecraft:water run return 0
execute if block ~ ~2 ~ minecraft:lava run return 0
execute if block ~ ~1 ~ minecraft:fire run return 0
execute if block ~ ~1 ~ minecraft:snow[layers=8] run return 0
execute if block ~ ~2 ~ minecraft:snow[layers=8] run return 0
return 1
