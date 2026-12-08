# Shared absolute deadlines prevent descendant captures from extending the chain.
execute if score #fire_now stats >= @s de_fire_until run return 0
execute if score #fire_now stats < @s de_fire_next run return 0
scoreboard players operation #fire_chain_until stats = @s de_fire_until
# Advance to the next original ten-tick boundary, skipping missed pulses after unload.
scoreboard players operation #fire_phase stats = #fire_now stats
scoreboard players operation #fire_phase stats -= #fire_chain_until stats
scoreboard players add #fire_phase stats 60
scoreboard players set #fire_interval stats 10
scoreboard players operation #fire_phase stats %= #fire_interval stats
scoreboard players operation #fire_chain_next stats = #fire_now stats
scoreboard players add #fire_chain_next stats 10
scoreboard players operation #fire_chain_next stats -= #fire_phase stats
scoreboard players operation @s de_fire_next = #fire_chain_next stats
scoreboard players operation #fire_owner stats = @s de_fire_owner
scoreboard players set #fire_count stats 0
execute as @e[type=marker,tag=de_fire_center] if score @s de_fire_owner = #fire_owner stats run scoreboard players add #fire_count stats 1
execute as @e[type=zombified_piglin,distance=..2.5,tag=!immune_elements,tag=!immune_guns,tag=!immune_explosives,tag=!combat_ignore,tag=!turned_zombie,tag=!monkey_bomb_decoy,tag=!solo_down_decoy,tag=!zbk.enemy_stunned] at @s run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/capture
execute as @e[type=wolf,distance=..2.5,tag=!immune_elements,tag=!immune_guns,tag=!immune_explosives,tag=!combat_ignore,tag=!turned_zombie,tag=!monkey_bomb_decoy,tag=!solo_down_decoy,tag=!zbk.enemy_stunned] at @s run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/capture
