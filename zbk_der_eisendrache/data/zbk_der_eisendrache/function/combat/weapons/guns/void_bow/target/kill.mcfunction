function zbk_der_eisendrache:combat/weapons/guns/void_bow/target/release
execute unless entity @s[tag=!immune_elements,tag=!immune_guns,tag=!immune_explosives,tag=!combat_ignore,tag=!turned_zombie,tag=!monkey_bomb_decoy,tag=!solo_down_decoy,tag=!panzer_ai] run return 0
scoreboard players operation #shooter_id stats = #void_owner stats
execute store result score #explosive_damage stats run data get entity @s Health 100
scoreboard players add #explosive_damage stats 99
scoreboard players set #void_scale stats 100
scoreboard players operation #explosive_damage stats /= #void_scale stats
scoreboard players set #blast_crawlers stats 0
scoreboard players set #blast_kill_bonus stats 50
particle minecraft:dragon_breath ~ ~1 ~ 0.4 0.7 0.4 0.02 25 force
playsound minecraft:entity.evoker.cast_spell master @a[distance=..16] ~ ~ ~ 0.5 1.4
function zbk:combat/weapons/effects/explosive/damage/apply_splash_damage
