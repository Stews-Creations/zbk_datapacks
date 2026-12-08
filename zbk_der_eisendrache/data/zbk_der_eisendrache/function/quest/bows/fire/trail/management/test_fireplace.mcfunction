# Prepare a repeatable cross-fireplace interaction test, with no trail shots required.
execute unless entity @s[type=player] run return 0
execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score @s id matches 1.. run return 0
function zbk_der_eisendrache:quest/fire_ring/management/test_complete
function zbk_der_eisendrache:quest/bows/fire/symbols/management/finish_rings
function zbk_der_eisendrache:quest/bows/fire/trail/initialize
scoreboard players set #symbol de_fp_state 2
scoreboard players set #spin de_fp_state 0
scoreboard players set #revealed de_fp_state 1
data remove storage zbk_der_eisendrache:fire_symbols spin
kill @e[tag=de_fp_clock_symbol]
execute if loaded 158 168 -111 run function zbk_der_eisendrache:quest/bows/fire/symbols/display/clock
function zbk_der_eisendrache:quest/fire_ring/display/completion_tint
scoreboard players set #stage de_ft_state 2
scoreboard players operation #owner de_ft_state = @s id
scoreboard players set #fireplace_fx de_ft_state 4
tp @s 195.5 155 -31.5 0 0
function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/tick
