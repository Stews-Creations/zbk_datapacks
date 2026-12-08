# Preview geometry only; scoring still requires the normal Fire quest and ride.
execute unless score #active zbk.de matches 1 run return 0
scoreboard players set #preview de_fc_done 1
execute in minecraft:overworld run function zbk_der_eisendrache:quest/fire_ring/management/tick
tellraw @s {text:"Circle preview enabled. Redstone gaps stay visible as their chunks load; quest progress is unchanged.",color:"gold"}
