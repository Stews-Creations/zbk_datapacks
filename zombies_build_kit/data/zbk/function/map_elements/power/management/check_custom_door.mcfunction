execute store result score #power_door_link global run scoreboard players get @s custom_door_id
execute unless score #power_door_link global matches 1.. run return 0
scoreboard players set #power_door_enabled global 0
execute as @e[type=marker,tag=custom_door_1,scores={custom_door_power=1}] if score @s custom_door_id = #power_door_link global run scoreboard players set #power_door_enabled global 1
execute if score #power_door_enabled global matches 1 run function zbk:map_elements/custom_door/buy/open
