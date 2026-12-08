execute unless score #1 de_fs_stage matches 1 run return 0
scoreboard players set #1 de_fs_stage 2
scoreboard players set #1 de_fs_timer 0
execute as @a at @s run playsound minecraft:entity.blaze.shoot master @s ~ ~ ~ 0.7 0.8
particle minecraft:flame 140.5 161.05 -96.5 0.5 0.15 0.5 0.05 35 force
function zbk_der_eisendrache:quest/fire_ring/souls/flight/path_1
summon item_display 140.5 161.05 -96.5 {Tags:["de_fs_runtime","de_fs_ball_1"],item_display:"fixed",item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"zbk_der_eisendrache:quest/bows/fire/castle_fireball"}},brightness:{block:15,sky:15},view_range:3f,teleport_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.8f,0.8f,0.8f]}}
