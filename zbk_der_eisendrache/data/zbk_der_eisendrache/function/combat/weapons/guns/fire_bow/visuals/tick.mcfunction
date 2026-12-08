execute unless score #active zbk.de matches 1 run return run kill @s
scoreboard players operation #fire_link stats = @s de_fire_id
scoreboard players set #fire_found stats 0
execute as @e[type=marker,distance=0..,tag=de_fire_center] if score @s de_fire_id = #fire_link stats if score @s de_fire_epoch = #epoch de_fire_epoch run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/visuals/read_center
execute unless score #fire_found stats matches 1 run return run kill @s
scoreboard players operation @s de_fire_age = #fire_visual_age stats
function zbk_der_eisendrache:combat/weapons/guns/fire_bow/visuals/pose
