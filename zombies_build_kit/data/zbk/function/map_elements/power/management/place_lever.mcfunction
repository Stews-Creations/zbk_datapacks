# Synchronize registered levers without changing their mounting face or direction.
execute if score #power power matches 0 as @e[type=marker,tag=power_marker] at @s if block ~ ~ ~ minecraft:lever[powered=true] run function zbk:map_elements/power/management/set_lever_state {powered:"false"}
execute if score #power power matches 1 as @e[type=marker,tag=power_marker] at @s if block ~ ~ ~ minecraft:lever[powered=false] run function zbk:map_elements/power/management/set_lever_state {powered:"true"}
