execute unless entity @s[type=player,scores={id=1..}] run return 0
execute unless score #active zbk.de matches 1 run return 0
execute at @s unless dimension minecraft:overworld run return 0
execute if score #preview de_fm matches 1.. run return run function zbk_der_eisendrache:quest/bows/debug/mask_off
execute at @s run function zbk_der_eisendrache:map_mask/preview
function zbk_der_eisendrache:debug_bows
