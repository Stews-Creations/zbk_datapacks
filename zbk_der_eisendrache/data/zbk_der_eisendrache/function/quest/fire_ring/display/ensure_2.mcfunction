execute unless loaded 156 162 -61 run return 0
execute unless loaded 156 162 -55 run return 0
execute unless loaded 162 162 -61 run return 0
execute unless loaded 162 162 -55 run return 0
execute if score #total de_fc_done matches 3.. if entity @e[type=item_display,tag=de_fc_2] run return 0
execute if entity @e[type=item_display,tag=de_fc_2] if entity @e[type=interaction,tag=de_fc_area_2] run return 0
kill @e[tag=de_fc_2]
function zbk_der_eisendrache:quest/fire_ring/display/spawn_2
