execute unless score #3 de_fs_stage matches 2 run return 0
scoreboard players set #3 de_fs_stage 3
scoreboard players add #total de_fs_stage 1
data remove storage zbk_der_eisendrache:fire_ring flights.r3
kill @e[tag=de_fs_ball_3]
particle minecraft:flame 159.5 180.5 -57.5 1.4 1.4 1.4 0.06 80 force
execute as @a at @s run playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.65 1.2
execute if score #total de_fs_stage matches 3 as @a at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.8 1.1
