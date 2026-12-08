scoreboard players set #void_count stats 0
execute as @e[tag=de_void_skull] if score @s de_void_owner = #void_owner stats run scoreboard players add #void_count stats 1
execute if score #void_count stats matches 18.. run return 0
summon item_display ~ ~ ~ {Tags:["de_void_runtime","de_void_skull","de_void_new"],item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"zbk_der_eisendrache:quest/bows/void/seeker"}},item_display:"fixed",brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.65f,0.65f,0.65f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[tag=de_void_new] run function zbk_der_eisendrache:combat/weapons/guns/void_bow/effects/configure
tag @e[tag=de_void_new] remove de_void_new
