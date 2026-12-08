scoreboard players operation #void_link stats = @s de_void_id
scoreboard players operation #void_owner stats = @s de_void_owner
particle minecraft:witch ~ ~ ~ 0.1 0.1 0.1 0 2 force
execute if score @s de_void_mode matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/void_bow/skull/consume
tag @e[tag=de_void_candidate] remove de_void_candidate
execute as @e[type=zombified_piglin,distance=..12,tag=!immune_elements,tag=!immune_guns,tag=!immune_explosives,tag=!combat_ignore,tag=!turned_zombie,tag=!monkey_bomb_decoy,tag=!solo_down_decoy,tag=!panzer_ai,tag=!zbk.enemy_stunned] unless entity @s[nbt={Health:0.0f}] run tag @s add de_void_candidate
execute as @e[type=wolf,distance=..12,tag=!immune_elements,tag=!immune_guns,tag=!immune_explosives,tag=!combat_ignore,tag=!turned_zombie,tag=!monkey_bomb_decoy,tag=!solo_down_decoy,tag=!panzer_ai,tag=!zbk.enemy_stunned] unless entity @s[nbt={Health:0.0f}] run tag @s add de_void_candidate
execute if entity @e[tag=de_void_candidate,distance=..12] facing entity @e[tag=de_void_candidate,distance=..12,sort=nearest,limit=1] eyes run function zbk_der_eisendrache:combat/weapons/guns/void_bow/skull/seek
tag @e[tag=de_void_candidate] remove de_void_candidate
