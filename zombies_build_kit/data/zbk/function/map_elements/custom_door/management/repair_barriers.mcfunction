# Run beside the affected door while its barrier collision is still in place.
execute unless entity @s[type=player] run return 0
execute unless dimension minecraft:overworld run return 0
execute unless entity @e[type=marker,tag=custom_door_1,distance=..8] run return 0
execute as @e[type=marker,tag=custom_door_1,distance=..8,sort=nearest,limit=1] run function zbk:map_elements/custom_door/reset/recovery/start
