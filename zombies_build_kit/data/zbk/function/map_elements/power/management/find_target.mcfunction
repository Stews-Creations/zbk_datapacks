execute if block ~ ~ ~ minecraft:lever run return run function zbk:map_elements/power/management/bind_lever
execute unless block ~ ~ ~ #zbk:raycast_pass run return run tellraw @s {text:"Aim directly at the power lever within six blocks.",color:"red"}
scoreboard players add #power_bind_steps global 1
execute if score #power_bind_steps global matches 60.. run return run tellraw @s {text:"No lever found within six blocks.",color:"red"}
execute positioned ^ ^ ^0.1 run function zbk:map_elements/power/management/find_target
