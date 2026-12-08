function zbk_der_eisendrache:quest/bows/fire/trail/shots/commit
scoreboard players set #stage de_ft_state 2
scoreboard players set @s de_ft_shot 3
scoreboard players set @s raycast_distance 10001
scoreboard players add #epoch de_ft_state 1
kill @e[tag=de_ft_runtime]
data remove storage zbk_der_eisendrache:fire_trail anchor
execute if score #shots de_ft_state matches ..3 if score #reward de_ft_state matches 0 run function zbk_der_eisendrache:quest/bows/fire/trail/reward/spawn
execute as @a at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.8 1.1
particle minecraft:flame ~ ~ ~ 0.45 0.6 0.45 0.04 50 force
function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/tick
return 1
