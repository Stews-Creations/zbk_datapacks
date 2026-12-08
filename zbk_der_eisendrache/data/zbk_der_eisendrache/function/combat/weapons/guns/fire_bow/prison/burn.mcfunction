particle minecraft:flame ~ ~0.9 ~ 0.45 0.8 0.45 0.015 7 force @a[distance=..48]
particle minecraft:smoke ~ ~1.5 ~ 0.3 0.4 0.3 0.01 2 force @a[distance=..48]
function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/spread
# Capture creates new links; restore this prison before damaging its own victim.
scoreboard players operation #fire_link stats = @s de_fire_id
scoreboard players operation #fire_owner stats = @s de_fire_owner
scoreboard players operation #fire_mod stats = @s de_fire_age
scoreboard players set #fire_interval stats 10
scoreboard players operation #fire_mod stats %= #fire_interval stats
scoreboard players set #fire_lethal stats 0
scoreboard players set #fire_damage stats 2
execute if score #fire_mod stats matches 0 as @e[tag=de_fire_held,distance=0..] if score @s de_fire_id = #fire_link stats at @s run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/hit
