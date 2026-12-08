execute unless score #active zbk.de matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/release
scoreboard players operation #fire_link stats = @s de_fire_id
scoreboard players set #fire_found stats 0
execute as @e[type=marker,distance=0..,tag=de_fire_center,scores={de_fire_mode=1}] if score @s de_fire_id = #fire_link stats if score @s de_fire_epoch = #epoch de_fire_epoch if score @s de_fire_age <= @s de_fire_hold run scoreboard players set #fire_found stats 1
execute unless score #fire_found stats matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/release
data merge entity @s {NoAI:1b,NoGravity:1b,Motion:[0.0d,0.0d,0.0d],fall_distance:0.0f}
# Keep the victim anchored to its own prison even when hit by another weapon.
execute as @e[type=marker,distance=0..,tag=de_fire_center] if score @s de_fire_id = #fire_link stats run data modify storage zbk:temp fire_anchor set from entity @s Pos
data modify entity @s Pos set from storage zbk:temp fire_anchor
data remove storage zbk:temp fire_anchor
