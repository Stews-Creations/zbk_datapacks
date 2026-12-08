tag @s add de_mm_served
execute unless dimension minecraft:overworld run return 0
execute unless score @s id matches 1.. run return 0
execute store result storage zbk_der_eisendrache:map_mask viewer.id int 1 run scoreboard players get @s id
function zbk_der_eisendrache:map_mask/view/session with storage zbk_der_eisendrache:map_mask viewer
