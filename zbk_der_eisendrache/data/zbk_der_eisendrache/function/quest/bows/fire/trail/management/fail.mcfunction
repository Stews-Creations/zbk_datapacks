scoreboard players add #epoch de_ft_state 1
scoreboard players set #stage de_ft_state 0
scoreboard players set #shots de_ft_state 0
kill @e[tag=de_ft_runtime]
data remove storage zbk_der_eisendrache:fire_trail anchor
execute as @a if score @s id = #owner de_ft_state at @s run playsound minecraft:block.fire.extinguish master @s ~ ~ ~ 0.7 0.8
