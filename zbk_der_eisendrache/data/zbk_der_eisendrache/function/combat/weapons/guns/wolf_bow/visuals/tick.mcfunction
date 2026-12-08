execute unless score #active zbk.de matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/visuals/remove
execute unless score @s de_wolf_epoch = #epoch de_wolf_epoch run return run function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/visuals/remove
scoreboard players operation #wolf_owner stats = @s de_wolf_owner
scoreboard players set #wolf_online stats 0
execute as @a if score @s id = #wolf_owner stats run scoreboard players set #wolf_online stats 1
execute unless score #wolf_online stats matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/visuals/remove
scoreboard players add @s de_wolf_age 1
tp @s ~ ~0.06 ~
particle minecraft:soul ~ ~0.5 ~ 0.2 0.4 0.2 0.01 2 force
execute if score @s de_wolf_age matches 20.. run kill @s
