# Called only after owner, airborne-window, weapon and circle-area validation.
scoreboard players set #1 de_fc_done 1
scoreboard players add #total de_fc_done 1
scoreboard players set @s raycast_distance 10001
function zbk_der_eisendrache:quest/fire_ring/display/ensure_1
execute as @a at @s run playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.8 1.5
playsound minecraft:item.firecharge.use master @a[x=140.5,y=161,z=-96.5,distance=..40] 140.5 161.05 -96.5 1 0.8
particle minecraft:flame 140.5 161.1 -96.5 1.5 0.08 1.5 0.025 35 force
execute if score #total de_fc_done matches 3 as @a at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.7 1.2
function zbk_der_eisendrache:quest/fire_ring/interactions/retire
return 1
