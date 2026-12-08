execute if entity @s[nbt={Health:0.0f}] run return 0
tag @s add de_wolf_hit
tag @s add raycast_hit
scoreboard players operation #shooter_id stats = #wolf_owner stats
scoreboard players set #explosive_damage stats 35
execute if score #wolf_charged stats matches 1 store result score #explosive_damage stats run data get entity @s Health 100
execute if score #wolf_charged stats matches 1 run scoreboard players add #explosive_damage stats 99
scoreboard players set #wolf_scale stats 100
execute if score #wolf_charged stats matches 1 run scoreboard players operation #explosive_damage stats /= #wolf_scale stats
scoreboard players set #blast_crawlers stats 0
scoreboard players set #blast_kill_bonus stats 50
execute if score #wolf_charged stats matches 1 positioned ~ ~0.3 ~ run function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/visuals/spawn
execute if score #wolf_charged stats matches 0 run function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/effects/slow
function zbk:combat/weapons/effects/explosive/damage/apply_splash_damage
