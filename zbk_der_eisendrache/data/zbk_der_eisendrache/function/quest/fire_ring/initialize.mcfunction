scoreboard players set #1 de_fc_done 0
scoreboard players set #2 de_fc_done 0
scoreboard players set #3 de_fc_done 0
scoreboard players set #total de_fc_done 0
scoreboard players set #test_unlock de_fc_done 0
execute in minecraft:overworld run kill @e[tag=de_fc_runtime]
# Retire old authored prototype presentation without deleting its placements.
execute in minecraft:overworld as @e[type=item_display,tag=fire_ring_courtyard] run data merge entity @s {view_range:0f}
execute in minecraft:overworld as @e[type=item_display,tag=fire_ring_courtyard] on passengers run data merge entity @s {view_range:0f}
execute in minecraft:overworld run tag @e[tag=fire_ring_courtyard] remove fire_ring_revealed

scoreboard players set #preview de_fc_done 0

tag @a remove de_fc_flight
execute in minecraft:overworld run tag @e[tag=de_fc_flight] remove de_fc_flight
scoreboard players reset * de_fc_shot
execute in minecraft:overworld run function zbk_der_eisendrache:quest/fire_ring/souls/initialize
function zbk_der_eisendrache:quest/bows/fire/symbols/initialize
