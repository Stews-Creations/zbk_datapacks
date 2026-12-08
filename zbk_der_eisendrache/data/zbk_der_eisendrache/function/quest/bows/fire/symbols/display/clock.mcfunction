kill @e[tag=de_fp_clock_symbol]
execute if score #symbol de_fp_state matches 1 run function zbk_der_eisendrache:quest/bows/fire/symbols/display/clock_model {symbol:1}
execute if score #symbol de_fp_state matches 2 run function zbk_der_eisendrache:quest/bows/fire/symbols/display/clock_model {symbol:2}
execute if score #symbol de_fp_state matches 3 run function zbk_der_eisendrache:quest/bows/fire/symbols/display/clock_model {symbol:3}
