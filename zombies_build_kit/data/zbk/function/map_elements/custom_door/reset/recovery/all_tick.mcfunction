execute unless score #cd_repair_all global matches 1 run return 0
execute in minecraft:overworld as @e[type=marker,tag=custom_door_1] unless score @s cd_repair_pass = #cd_repair_run global run tag @s add cd_repair_pending
execute in minecraft:overworld unless entity @e[type=marker,tag=custom_door_1,tag=cd_repair_pending,tag=!cd_repair_tried] run tag @e[tag=cd_repair_tried] remove cd_repair_tried
execute in minecraft:overworld as @e[type=marker,tag=custom_door_1,tag=cd_repair_pending,tag=!cd_repair_tried,limit=1] at @s run function zbk:map_elements/custom_door/reset/recovery/all_one
