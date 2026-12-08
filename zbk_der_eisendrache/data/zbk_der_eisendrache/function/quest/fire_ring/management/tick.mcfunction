function zbk_der_eisendrache:quest/fire_ring/interactions/retire
execute as @a at @s run function zbk_der_eisendrache:quest/fire_ring/management/track_flight
scoreboard players set #de_fc_airborne temp 0
execute as @a[tag=de_fc_flight] at @s if score @s id = #2 de_bow_owner store result score #de_fc_airborne temp run function zbk_der_eisendrache:quest/fire_ring/interactions/eligible
execute if score #rock de_fr_stage matches 3 if score #1 de_fc_done matches 1 if loaded 140 160 -97 run function zbk_der_eisendrache:quest/fire_ring/display/ensure_1
execute if score #rock de_fr_stage matches 3 if score #1 de_fc_done matches 0 if score #de_fc_airborne temp matches 1 if loaded 140 160 -97 run function zbk_der_eisendrache:quest/fire_ring/display/ensure_1
execute if score #1 de_fc_done matches 0 unless score #de_fc_airborne temp matches 1 unless score #preview de_fc_done matches 1 run kill @e[tag=de_fc_1]
execute if score #rock de_fr_stage matches 3 if score #2 de_fc_done matches 1 if loaded 159 162 -58 run function zbk_der_eisendrache:quest/fire_ring/display/ensure_2
execute if score #rock de_fr_stage matches 3 if score #2 de_fc_done matches 0 if score #de_fc_airborne temp matches 1 if loaded 159 162 -58 run function zbk_der_eisendrache:quest/fire_ring/display/ensure_2
execute if score #2 de_fc_done matches 0 unless score #de_fc_airborne temp matches 1 unless score #preview de_fc_done matches 1 run kill @e[tag=de_fc_2]
execute if score #rock de_fr_stage matches 3 if score #3 de_fc_done matches 1 if loaded 126 135 -22 run function zbk_der_eisendrache:quest/fire_ring/display/ensure_3
execute if score #rock de_fr_stage matches 3 if score #3 de_fc_done matches 0 if score #de_fc_airborne temp matches 1 if loaded 126 135 -22 run function zbk_der_eisendrache:quest/fire_ring/display/ensure_3
execute if score #3 de_fc_done matches 0 unless score #de_fc_airborne temp matches 1 unless score #preview de_fc_done matches 1 run kill @e[tag=de_fc_3]
execute unless score #rock de_fr_stage matches 3 unless score #preview de_fc_done matches 1 run kill @e[tag=de_fc_runtime]

execute if score #preview de_fc_done matches 1 run function zbk_der_eisendrache:quest/fire_ring/display/ensure_1
execute if score #preview de_fc_done matches 1 run function zbk_der_eisendrache:quest/fire_ring/display/ensure_2
execute if score #preview de_fc_done matches 1 run function zbk_der_eisendrache:quest/fire_ring/display/ensure_3
function zbk_der_eisendrache:quest/fire_ring/souls/on_tick
function zbk_der_eisendrache:quest/fire_ring/display/completion_tint
