execute as @e[type=item] if data entity @s Item.components."minecraft:custom_data".fire_soul_killer at @s run function zbk_der_eisendrache:quest/fire_ring/souls/native_drop
execute unless score #1 de_fs_stage matches 2 run kill @e[tag=de_fs_ball_1]
execute unless score #2 de_fs_stage matches 2 run kill @e[tag=de_fs_ball_2]
execute unless score #3 de_fs_stage matches 2 run kill @e[tag=de_fs_ball_3]
execute store result score #de_fs_ready temp run function zbk_der_eisendrache:quest/fire_ring/souls/ready
execute unless score #de_fs_ready temp matches 1 run execute as @e[type=zombified_piglin,nbt={DeathLootTable:"zbk_der_eisendrache:quest/fire_ring/piglin"}] run data remove entity @s DeathLootTable
execute unless score #de_fs_ready temp matches 1 run return 0
execute as @e[type=zombified_piglin,nbt=!{DeathLootTable:"zbk_der_eisendrache:quest/fire_ring/piglin"}] run function zbk_der_eisendrache:quest/fire_ring/souls/prepare_native
execute if loaded 140 161 -97 unless entity @e[tag=de_fs_anchor_1] run summon marker 140.5 161.05 -96.5 {Tags:["de_fs_runtime","de_fs_anchor_1"]}
execute if score #1 de_fs_stage matches 1 run scoreboard players remove #1 de_fs_timer 1
execute if score #1 de_fs_stage matches 1 if score #1 de_fs_timer matches ..0 run function zbk_der_eisendrache:quest/fire_ring/souls/launch/1
execute if score #1 de_fs_stage matches 2 run function zbk_der_eisendrache:quest/fire_ring/souls/flight/tick_1
execute if loaded 159 163 -58 unless entity @e[tag=de_fs_anchor_2] run summon marker 159.5 163.05 -57.5 {Tags:["de_fs_runtime","de_fs_anchor_2"]}
execute if score #2 de_fs_stage matches 1 run scoreboard players remove #2 de_fs_timer 1
execute if score #2 de_fs_stage matches 1 if score #2 de_fs_timer matches ..0 run function zbk_der_eisendrache:quest/fire_ring/souls/launch/2
execute if score #2 de_fs_stage matches 2 run function zbk_der_eisendrache:quest/fire_ring/souls/flight/tick_2
execute if loaded 126 136 -22 unless entity @e[tag=de_fs_anchor_3] run summon marker 126.5 136.05 -21.5 {Tags:["de_fs_runtime","de_fs_anchor_3"]}
execute if score #3 de_fs_stage matches 1 run scoreboard players remove #3 de_fs_timer 1
execute if score #3 de_fs_stage matches 1 if score #3 de_fs_timer matches ..0 run function zbk_der_eisendrache:quest/fire_ring/souls/launch/3
execute if score #3 de_fs_stage matches 2 run function zbk_der_eisendrache:quest/fire_ring/souls/flight/tick_3
execute as @e[type=marker,tag=de_fs_soul] at @s run function zbk_der_eisendrache:quest/fire_ring/souls/animation/tick with entity @s data
scoreboard players add #fx de_fs_timer 1
execute if score #fx de_fs_timer matches 4.. as @a at @s run function zbk_der_eisendrache:quest/fire_ring/souls/effects/player
execute if score #fx de_fs_timer matches 4.. run scoreboard players set #fx de_fs_timer 0
