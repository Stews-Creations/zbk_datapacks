execute unless loaded 123 135 -25 run return 0
execute unless loaded 123 135 -19 run return 0
execute unless loaded 129 135 -25 run return 0
execute unless loaded 129 135 -19 run return 0
execute if score #total de_fc_done matches 3.. if entity @e[type=item_display,tag=de_fc_3] run return 0
execute if entity @e[type=item_display,tag=de_fc_3] if entity @e[type=interaction,tag=de_fc_area_3] run return 0
kill @e[tag=de_fc_3]
function zbk_der_eisendrache:quest/fire_ring/display/spawn_3
