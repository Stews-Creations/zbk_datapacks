execute if score #running de_fm matches 1 run function zbk_der_eisendrache:map_mask/scan/tick
execute unless score #preview de_fm matches 1.. run return 0
scoreboard players remove #preview de_fm 1
execute unless entity @a[tag=!de_mm_served] run tag @a remove de_mm_served
execute as @a[tag=!de_mm_served,limit=1] at @s run function zbk_der_eisendrache:map_mask/view/player
execute as @a[tag=!de_mm_served,limit=1] at @s run function zbk_der_eisendrache:map_mask/view/player
execute as @a[tag=!de_mm_served,limit=1] at @s run function zbk_der_eisendrache:map_mask/view/player
execute as @a[tag=!de_mm_served,limit=1] at @s run function zbk_der_eisendrache:map_mask/view/player
