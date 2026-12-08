function zbk_der_eisendrache:quest/bows/fire/symbols/display/fireplaces
execute if score #test_clock de_fp_state matches 1 run function zbk_der_eisendrache:quest/bows/fire/symbols/management/prepare_clock
execute unless score #total de_fs_stage matches 3 run return 0
execute unless score #clock de_fq_stage matches 2 run return 0
execute unless loaded 158 168 -111 run return 0
execute unless entity @e[type=interaction,tag=de_fp_clock_target] run summon interaction 158.55 167.6 -110.5 {Tags:["de_fp_runtime","de_fp_clock_target"],width:1.6f,height:1.8f,response:1b}
execute as @e[type=interaction,tag=de_fp_clock_target] at @s if data entity @s attack.player run function zbk_der_eisendrache:quest/bows/fire/symbols/interactions/attack
execute as @e[type=interaction,tag=de_fp_clock_target] at @s if data entity @s interaction.player run function zbk_der_eisendrache:quest/bows/fire/symbols/interactions/click
execute if score #spin de_fp_state matches 1.. run function zbk_der_eisendrache:quest/bows/fire/symbols/animation/tick
execute if score #revealed de_fp_state matches 1 if score #symbol de_fp_state matches 1..3 unless entity @e[tag=de_fp_clock_symbol] run function zbk_der_eisendrache:quest/bows/fire/symbols/display/clock
