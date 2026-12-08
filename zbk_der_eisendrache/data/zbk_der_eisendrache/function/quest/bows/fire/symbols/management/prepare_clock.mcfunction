execute unless loaded 158 168 -111 run return 0
execute if score #clock de_fq_stage matches 1.. run return run scoreboard players set #test_clock de_fp_state 0
execute unless data storage zbk_der_eisendrache:fire_quest fixed_saved run function zbk_der_eisendrache:quest/bows/fire/clock/wall/save
execute unless data storage zbk_der_eisendrache:fire_quest fixed_saved run return 0
execute positioned 158.98 168.5 -110.5 rotated 90 0 run function zbk_der_eisendrache:quest/bows/fire/clock/animations/reveal
scoreboard players set #test_clock de_fp_state 0
