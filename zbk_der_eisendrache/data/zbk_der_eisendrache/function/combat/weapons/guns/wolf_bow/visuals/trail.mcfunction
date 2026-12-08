execute unless score #active zbk.de matches 1 run return 0
execute unless score #gun_id stats matches 18 run return 0
scoreboard players operation #wolf_trail stats = @s raycast_distance
scoreboard players set #wolf_spacing stats 5
scoreboard players operation #wolf_trail stats %= #wolf_spacing stats
execute if score #wolf_trail stats matches 0 run particle minecraft:soul_fire_flame ~ ~ ~ 0.18 0.18 0.18 0 2 force
