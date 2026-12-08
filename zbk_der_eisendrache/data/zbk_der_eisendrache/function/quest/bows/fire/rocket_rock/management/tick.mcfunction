execute if loaded 81 83 81 unless entity @e[tag=de_fr_rock] run function zbk_der_eisendrache:quest/bows/fire/rocket_rock/display/rock
execute if loaded 81 83 81 unless entity @e[tag=de_fr_target] run function zbk_der_eisendrache:quest/bows/fire/rocket_rock/display/target
execute as @e[tag=de_fr_rock] unless score @s de_fr_stage = #rock de_fr_stage run function zbk_der_eisendrache:quest/bows/fire/rocket_rock/display/sync
execute if score #rock de_fr_stage matches 1 run scoreboard players remove #rock de_fr_timer 1
execute if score #rock de_fr_stage matches 1 if score #rock de_fr_timer matches ..0 run function zbk_der_eisendrache:quest/bows/fire/rocket_rock/sequence/expire
execute if score #rock de_fr_stage matches 2 run function zbk_der_eisendrache:quest/bows/fire/rocket_rock/sequence/flight_tick
execute if score #rock de_fr_stage matches 3 unless score #orb_state de_ft_state matches 4.. if loaded 159 180 -58 unless entity @e[tag=de_fr_orb] run function zbk_der_eisendrache:quest/bows/fire/rocket_rock/display/orb
execute unless score #rock de_fr_stage matches 3 run kill @e[tag=de_fr_orb]
scoreboard players add #rock de_fr_fx 1
execute if score #rock de_fr_fx matches 4.. run function zbk_der_eisendrache:quest/bows/fire/rocket_rock/effects/ambient

execute if score #rock de_fr_stage matches 1 if loaded 81 83 81 unless entity @e[tag=de_fr_inset] run function zbk_der_eisendrache:quest/bows/fire/rocket_rock/display/inset
execute unless score #rock de_fr_stage matches 1 run kill @e[tag=de_fr_inset]
