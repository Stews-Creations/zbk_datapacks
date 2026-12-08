# Explicit overworld context also supports provider deselection/reset from another dimension.
scoreboard players set #clock de_fq_stage 0
scoreboard players set #clock de_fq_timer 0
scoreboard players reset #2 de_bow_owner
scoreboard players reset #2 de_bow_ready
scoreboard players reset #2 de_bow_started
execute in minecraft:overworld run kill @e[tag=de_fq_runtime]
execute in minecraft:overworld run kill @e[tag=de_bow_2_runtime]
execute in minecraft:overworld run function zbk_der_eisendrache:quest/bows/fire/clock/management/retire_placements
execute in minecraft:overworld run function zbk_der_eisendrache:quest/bows/fire/clock/wall/restore

scoreboard players set #arrow de_fq_fx 0
execute in minecraft:overworld run kill @e[tag=de_fq_symbol]
function zbk_der_eisendrache:quest/bows/fire/rocket_rock/initialize
