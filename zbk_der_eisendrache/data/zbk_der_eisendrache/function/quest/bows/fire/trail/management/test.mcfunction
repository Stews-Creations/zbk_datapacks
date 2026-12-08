# One-command setup for the five-shot fireplace route.
execute unless entity @s[type=player] run return 0
execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score @s id matches 1.. run return 0
function zbk_der_eisendrache:quest/fire_ring/management/test_complete
function zbk_der_eisendrache:quest/bows/fire/symbols/management/finish_rings
function zbk_der_eisendrache:quest/bows/fire/trail/management/select_test_route
execute if score #symbol de_fp_state matches 1 run tellraw @s {text:"Two arrows: start at the lit ring 159 162 -58. Fireplace: 227 156 -95. Five shots maximum.",color:"gold"}
execute if score #symbol de_fp_state matches 2 run tellraw @s {text:"Cross: start at the lit ring 126 135 -22. Fireplace: 195 155 -28. Five shots maximum.",color:"gold"}
execute if score #symbol de_fp_state matches 3 run tellraw @s {text:"Three arrows: start at the lit ring 140 160 -97. Fireplace: 203 150 -13. Five shots maximum.",color:"gold"}
