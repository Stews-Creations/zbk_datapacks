# Shared blast damage preserves fractional health and credit without headshots/procs.
execute if entity @s[tag=immune_elements] run return 0
execute if entity @s[tag=immune_guns] run return 0
execute if entity @s[tag=panzer_ai] run return 0
scoreboard players operation #shooter_id stats = #fire_owner stats
scoreboard players operation #explosive_damage stats = #fire_damage stats
execute if score #fire_lethal stats matches 1 store result score #explosive_damage stats run data get entity @s Health 100
execute if score #fire_lethal stats matches 1 run scoreboard players add #explosive_damage stats 99
scoreboard players set #fire_scale stats 100
execute if score #fire_lethal stats matches 1 run scoreboard players operation #explosive_damage stats /= #fire_scale stats
scoreboard players set #blast_crawlers stats 0
scoreboard players set #blast_kill_bonus stats 50
function zbk:combat/weapons/effects/explosive/damage/apply_splash_damage
