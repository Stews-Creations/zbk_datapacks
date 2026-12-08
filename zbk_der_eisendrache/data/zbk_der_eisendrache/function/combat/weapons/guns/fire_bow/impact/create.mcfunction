scoreboard players set #fire_pending stats 0
execute unless score #active zbk.de matches 1 run return 0
execute unless score #player stats matches 1.. run return 0
scoreboard players operation #fire_owner stats = #player stats
# Bound loaded runtime to 24 centers per shooter; never evict another owner.
scoreboard players set #fire_count stats 0
execute as @e[type=marker,tag=de_fire_center] if score @s de_fire_owner = #fire_owner stats run scoreboard players add #fire_count stats 1
particle minecraft:flame ~ ~0.2 ~ 0.3 0.2 0.3 0.03 18 force @a[distance=..48]
playsound minecraft:item.firecharge.use master @a[distance=..24] ~ ~ ~ 0.7 0.8
execute if score #fire_charged stats matches 0 if score #fire_count stats matches ..23 run execute summon marker run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/configure_burn
# One spread clock per charged impact, inherited by every descendant.
execute store result score #fire_chain_next stats run time query gametime
scoreboard players operation #fire_chain_until stats = #fire_chain_next stats
scoreboard players add #fire_chain_next stats 10
scoreboard players add #fire_chain_until stats 60
execute if score #fire_charged stats matches 1 run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/capture_nearby
