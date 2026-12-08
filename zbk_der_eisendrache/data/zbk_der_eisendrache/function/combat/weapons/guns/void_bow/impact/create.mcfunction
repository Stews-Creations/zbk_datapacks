scoreboard players set #void_pending stats 0
execute unless score #active zbk.de matches 1 run return 0
execute unless score #player stats matches 1.. run return 0
scoreboard players operation #void_owner stats = #player stats
particle minecraft:witch ~ ~0.5 ~ 0.7 0.7 0.7 0.1 25 force
playsound minecraft:entity.evoker.prepare_attack master @a[distance=..24] ~ ~ ~ 0.7 0.8
execute if score #void_charged stats matches 0 as @e[type=zombified_piglin,distance=..2,tag=!immune_elements,tag=!immune_guns,tag=!immune_explosives,tag=!combat_ignore,tag=!turned_zombie,tag=!monkey_bomb_decoy,tag=!solo_down_decoy,tag=!panzer_ai] at @s run function zbk_der_eisendrache:combat/weapons/guns/void_bow/effects/blast
execute if score #void_charged stats matches 0 as @e[type=wolf,distance=..2,tag=!immune_elements,tag=!immune_guns,tag=!immune_explosives,tag=!combat_ignore,tag=!turned_zombie,tag=!monkey_bomb_decoy,tag=!solo_down_decoy,tag=!panzer_ai] at @s run function zbk_der_eisendrache:combat/weapons/guns/void_bow/effects/blast
execute if score #void_charged stats matches 0 positioned ~ ~1 ~ run return run function zbk_der_eisendrache:combat/weapons/guns/void_bow/skull/spawn
scoreboard players set #void_portals stats 0
execute as @e[tag=de_void_portal] if score @s de_void_owner = #void_owner stats run scoreboard players add #void_portals stats 1
execute if score #void_portals stats matches 3.. run return 0
summon marker ~ ~ ~ {Tags:["de_void_runtime","de_void_portal","de_void_new"]}
execute as @e[tag=de_void_new] run function zbk_der_eisendrache:combat/weapons/guns/void_bow/effects/configure
tag @e[tag=de_void_new] remove de_void_new
execute positioned ~1 ~1 ~ run function zbk_der_eisendrache:combat/weapons/guns/void_bow/skull/spawn
execute positioned ~-1 ~1 ~ run function zbk_der_eisendrache:combat/weapons/guns/void_bow/skull/spawn
execute positioned ~ ~1 ~1 run function zbk_der_eisendrache:combat/weapons/guns/void_bow/skull/spawn
execute positioned ~ ~1 ~-1 run function zbk_der_eisendrache:combat/weapons/guns/void_bow/skull/spawn
execute positioned ~0.7 ~2 ~0.7 run function zbk_der_eisendrache:combat/weapons/guns/void_bow/skull/spawn
execute positioned ~-0.7 ~2 ~-0.7 run function zbk_der_eisendrache:combat/weapons/guns/void_bow/skull/spawn
