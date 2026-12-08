execute unless score #active zbk.de matches 1 run return 0
execute unless score #player stats matches 1.. run return 0
execute if score #wolf_charged stats matches 0 run scoreboard players set #wolf_pending stats 0
scoreboard players operation #wolf_owner stats = #player stats
particle minecraft:soul_fire_flame ~ ~1 ~ 1 0.5 1 0.08 25 force
playsound minecraft:entity.warden.sonic_boom master @a[distance=..24] ~ ~ ~ 0.4 1.7
execute as @e[type=zombified_piglin,distance=..2.5,tag=!immune_elements,tag=!immune_guns,tag=!immune_explosives,tag=!combat_ignore,tag=!turned_zombie,tag=!monkey_bomb_decoy,tag=!solo_down_decoy,tag=!panzer_ai,tag=!de_wolf_hit] at @s run function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/effects/hit
execute as @e[type=wolf,distance=..2.5,tag=!immune_elements,tag=!immune_guns,tag=!immune_explosives,tag=!combat_ignore,tag=!turned_zombie,tag=!monkey_bomb_decoy,tag=!solo_down_decoy,tag=!panzer_ai,tag=!de_wolf_hit] at @s run function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/effects/hit
