function zbk_der_eisendrache:quest/bows/fire/clock/display/ensure_wheel
execute if data storage zbk_der_eisendrache:fire_symbols spin[0] run function zbk_der_eisendrache:quest/bows/fire/symbols/animation/step with storage zbk_der_eisendrache:fire_symbols spin[0]
data remove storage zbk_der_eisendrache:fire_symbols spin[0]
scoreboard players remove #spin de_fp_state 1
execute if score #spin de_fp_state matches ..0 run function zbk_der_eisendrache:quest/bows/fire/symbols/animation/finish
