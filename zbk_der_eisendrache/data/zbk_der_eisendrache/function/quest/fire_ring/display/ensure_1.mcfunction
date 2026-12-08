execute unless loaded 137 160 -100 run return 0
execute unless loaded 137 160 -94 run return 0
execute unless loaded 143 160 -100 run return 0
execute unless loaded 143 160 -94 run return 0
execute if score #total de_fc_done matches 3.. if entity @e[type=item_display,tag=de_fc_1] run return 0
execute if entity @e[type=item_display,tag=de_fc_1] if entity @e[type=interaction,tag=de_fc_area_1] run return 0
kill @e[tag=de_fc_1]
function zbk_der_eisendrache:quest/fire_ring/display/spawn_1
