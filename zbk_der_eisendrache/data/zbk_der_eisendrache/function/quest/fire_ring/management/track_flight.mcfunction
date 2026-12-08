# This is shooter state, independent of the ray sample position.
execute unless dimension minecraft:overworld run return run tag @s remove de_fc_flight
execute unless score #active zbk.de matches 1 run return run tag @s remove de_fc_flight
execute unless score #rock de_fr_stage matches 3 run return run tag @s remove de_fc_flight
execute unless score @s id = #2 de_bow_owner run return run tag @s remove de_fc_flight
execute if entity @s[team=downed] run return run tag @s remove de_fc_flight
execute if entity @s[nbt={OnGround:1b}] run return run tag @s remove de_fc_flight
# Only a genuine active jump-pad ride can open a new airborne window.
scoreboard players set #de_fc_vehicle temp 0
execute if entity @s[tag=jump_pad_flying] on vehicle if entity @s[type=armor_stand,tag=jump_arc_vehicle,tag=!jump_arc_cleanup] run scoreboard players set #de_fc_vehicle temp 1
execute if score #de_fc_vehicle temp matches 1 run tag @s add de_fc_flight
