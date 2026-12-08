$execute unless loaded $(x) $(y) $(z) run return 0
execute store result score #de_ft_cell temp run function zbk_der_eisendrache:quest/bows/fire/trail/landing/check with storage zbk_der_eisendrache:fire_trail query
execute if score #de_ft_cell temp matches 1 run return 1
# Do not pass through roofs, barriers, or other blocked surfaces to find a lower floor.
$execute positioned $(x) $(y) $(z) unless block ~ ~ ~ #zbk_der_eisendrache:map_mask_clearance run return 0
scoreboard players add #de_ft_drop temp 1
execute if score #de_ft_drop temp matches 64.. run return 0
$scoreboard players set #de_ft_y temp $(y)
scoreboard players remove #de_ft_y temp 1
execute store result storage zbk_der_eisendrache:fire_trail query.y int 1 run scoreboard players get #de_ft_y temp
return run function zbk_der_eisendrache:quest/bows/fire/trail/landing/descend with storage zbk_der_eisendrache:fire_trail query
