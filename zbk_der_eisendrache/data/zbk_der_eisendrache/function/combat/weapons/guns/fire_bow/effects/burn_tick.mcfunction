particle minecraft:flame ~ ~0.1 ~ 0.7 0.05 0.7 0.005 3 force @a[distance=..48]
particle minecraft:smoke ~ ~0.25 ~ 0.6 0.1 0.6 0.01 1 force @a[distance=..48]
scoreboard players operation #fire_mod stats = @s de_fire_age
scoreboard players set #fire_interval stats 10
scoreboard players operation #fire_mod stats %= #fire_interval stats
scoreboard players set #fire_lethal stats 0
execute if score #fire_mod stats matches 0 run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/pulse
scoreboard players add @s de_fire_age 1
execute if score @s de_fire_age matches 60.. run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/remove
