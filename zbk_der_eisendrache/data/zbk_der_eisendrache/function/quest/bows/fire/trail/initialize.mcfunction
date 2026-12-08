scoreboard players add #epoch de_ft_state 1
scoreboard players set #stage de_ft_state 0
scoreboard players set #shots de_ft_state 0
scoreboard players set #reward de_ft_state 0
scoreboard players reset * de_ft_shot
data remove storage zbk_der_eisendrache:fire_trail anchor
execute in minecraft:overworld run kill @e[tag=de_ft_runtime]
execute in minecraft:overworld run kill @e[tag=de_ft_reward]
scoreboard players reset * de_ft_jump
scoreboard players set #fireplace_fx de_ft_state 0
data remove storage zbk_der_eisendrache:fire_trail click
scoreboard players set #orb_state de_ft_state 0
scoreboard players set #orb_y de_ft_state 18050
data remove storage zbk_der_eisendrache:fire_trail orb
execute in minecraft:overworld as @e[type=item_display,tag=de_fr_orb] run data merge entity @s {teleport_duration:0,transformation:{scale:[3f,3f,3f]}}
execute in minecraft:overworld run tp @e[type=item_display,tag=de_fr_orb] 159.5 180.5 -57.5
scoreboard players set #orb_time de_ft_state 0
scoreboard players set #arrow_y de_ft_state 16332
data remove storage zbk_der_eisendrache:fire_trail arrow

function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/reset
