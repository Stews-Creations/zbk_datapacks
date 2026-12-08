# Eligibility belongs to this release, not the player's state when a hit is resolved.
execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #rock de_fr_stage matches 3 run return 0
execute unless score @s de_fc_shot matches 1 run return 0
execute if score #1 de_fc_done matches 0 if predicate zbk_der_eisendrache:fire_circle_area_1 run return run function zbk_der_eisendrache:quest/fire_ring/interactions/complete_1
execute if score #2 de_fc_done matches 0 if predicate zbk_der_eisendrache:fire_circle_area_2 run return run function zbk_der_eisendrache:quest/fire_ring/interactions/complete_2
execute if score #3 de_fc_done matches 0 if predicate zbk_der_eisendrache:fire_circle_area_3 run return run function zbk_der_eisendrache:quest/fire_ring/interactions/complete_3
return 0
