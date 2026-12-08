# Compensate the fixed item-display facing so the modeled front faces the room.
# Red painted target on the room-facing surface of the intact wall.
execute if data storage zbk_der_eisendrache:fire_quest fixed_broken run return 0
execute unless loaded 158 168 -111 run return 0
execute unless block 158 168 -111 minecraft:cobblestone_stairs run return 0
execute if entity @e[type=item_display,tag=de_fq_symbol] run return 0
summon item_display 157.985 168.5 -110.5 {Tags:["de_fq_symbol"],Rotation:[90f,0f],item_display:"fixed",brightness:{block:12,sky:12},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"zbk_der_eisendrache:quest/bows/fire/shoot_symbol"}},transformation:{scale:[1.7f,1.7f,1.7f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,1f,0f,0f]}}
