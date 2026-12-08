scoreboard players set #rock de_fr_stage 0
scoreboard players set #rock de_fr_timer 0
scoreboard players set #rock de_fr_fx 0
data remove storage zbk_der_eisendrache:fire_quest flight
execute in minecraft:overworld run kill @e[tag=de_fr_runtime]
function zbk_der_eisendrache:quest/fire_ring/initialize
