# Shared bow/fire already resolved charge, active slot, ammo and duplicate input.
execute unless score #active zbk.de matches 1 run return 0
scoreboard players set #wolf_pending stats 1
scoreboard players operation #wolf_charged stats = @s bow_is_charged
execute if score @s bow_is_charged matches 0 run function zbk:combat/weapons/mechanics/raycast/start with storage zbk:weapons guns.wolf_bow
execute if score @s bow_is_charged matches 1 run function zbk:combat/weapons/mechanics/raycast/start with storage zbk:weapons guns.wolf_bow_charged
tag @e[tag=de_wolf_hit] remove de_wolf_hit
# Misses and interrupted/immune hits must not leak an impact request.
scoreboard players set #wolf_pending stats 0
execute if score @s active_weapon matches 0 run scoreboard players remove @s ammo_1 1
execute if score @s active_weapon matches 1 run scoreboard players remove @s ammo_2 1
execute if score @s active_weapon matches 2 run scoreboard players remove @s ammo_3 1
execute if score @s bow_is_charged matches 1 if score @s active_weapon matches 0 run scoreboard players remove @s ammo_1 1
execute if score @s bow_is_charged matches 1 if score @s active_weapon matches 1 run scoreboard players remove @s ammo_2 1
execute if score @s bow_is_charged matches 1 if score @s active_weapon matches 2 run scoreboard players remove @s ammo_3 1
