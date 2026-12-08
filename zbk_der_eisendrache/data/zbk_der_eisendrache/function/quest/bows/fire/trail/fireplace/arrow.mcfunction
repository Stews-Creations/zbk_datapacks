# Reuse the original broken Fire arrow model; this is a placed quest display.
tag @s add de_ft_runtime
tag @s add de_ft_fireplace_arrow
scoreboard players operation @s de_ft_epoch = #epoch de_ft_state
data merge entity @s {item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"zbk_der_eisendrache:quest/bows/arrows/fire_broken"}},item_display:"fixed",brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.65f,0.65f,0.65f]}}
# Seat the model base on the hearth, 0.7 blocks deeper than the interaction target.
# Model bottom is 0.315 blocks below its display origin at the existing 0.65 scale.
execute if score #symbol de_fp_state matches 1 run tp @s 226.5 155.32 -94.5 90 0
execute if score #symbol de_fp_state matches 2 run tp @s 195.5 155.32 -28.5 180 0
execute if score #symbol de_fp_state matches 3 run tp @s 202.5 150.32 -12.5 90 0
