execute unless score #active zbk.de matches 1 run return 0
execute if score #test_unlock de_fc_done matches 1 in minecraft:overworld run function zbk_der_eisendrache:quest/fire_ring/management/unlock_test_pads
execute in minecraft:overworld run function zbk_der_eisendrache:quest/fire_ring/management/tick
