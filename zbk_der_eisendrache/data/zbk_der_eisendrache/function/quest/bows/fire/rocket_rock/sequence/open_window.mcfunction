execute unless score #active zbk.de matches 1 run return 0
execute unless score #2 de_bow_started matches 1 run return 0
execute unless score #rock de_fr_stage matches 0 run return 0
scoreboard players set #rock de_fr_stage 1
scoreboard players set #rock de_fr_timer 200
execute in minecraft:overworld run function zbk_der_eisendrache:quest/bows/fire/rocket_rock/display/sync
execute in minecraft:overworld positioned 81.552 84.371 80.74 run playsound minecraft:block.furnace.fire_crackle master @a[distance=..40] ~ ~ ~ 1 0.8
