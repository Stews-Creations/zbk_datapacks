function zbk_der_eisendrache:quest/bows/fire/trail/initialize
execute store result score #symbol de_fp_state run random value 1..3
scoreboard players set #spin de_fp_state 0
scoreboard players set #revealed de_fp_state 1
data remove storage zbk_der_eisendrache:fire_symbols spin
kill @e[tag=de_fp_clock_symbol]
execute if loaded 158 168 -111 run function zbk_der_eisendrache:quest/bows/fire/symbols/display/clock
function zbk_der_eisendrache:quest/fire_ring/display/completion_tint
