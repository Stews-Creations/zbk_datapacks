scoreboard players set #symbol de_fp_state 0
scoreboard players set #test_clock de_fp_state 0
execute in minecraft:overworld run kill @e[tag=de_fp_runtime]
scoreboard players set #spin de_fp_state 0
scoreboard players set #revealed de_fp_state 0
data remove storage zbk_der_eisendrache:fire_symbols spin
execute in minecraft:overworld as @e[type=item_display,tag=de_fq_wheel] run data merge entity @s {start_interpolation:0,transformation:{left_rotation:[0f,0f,0f,1f]}}
function zbk_der_eisendrache:quest/bows/fire/trail/initialize
