scoreboard players set #wolf_count stats 0
execute as @e[tag=de_wolf_runtime] if score @s de_wolf_owner = #wolf_owner stats run scoreboard players add #wolf_count stats 1
execute if score #wolf_count stats matches 32.. run return 0
summon item_display ~ ~ ~ {Tags:["de_wolf_runtime","de_wolf_new"],item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"zbk_der_eisendrache:quest/bows/wolf/soul"}},item_display:"fixed",brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.8f,1.4f,0.6f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players operation @e[tag=de_wolf_new] de_wolf_owner = #wolf_owner stats
scoreboard players operation @e[tag=de_wolf_new] de_wolf_epoch = #epoch de_wolf_epoch
scoreboard players set @e[tag=de_wolf_new] de_wolf_age 0
tag @e[tag=de_wolf_new] remove de_wolf_new
