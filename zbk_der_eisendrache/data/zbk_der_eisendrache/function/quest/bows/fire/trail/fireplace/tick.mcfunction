execute if score #orb_state de_ft_state matches 4.. run function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/clear
scoreboard players add #fireplace_fx de_ft_state 1
execute if score #symbol de_fp_state matches 1 positioned 225.8 155.8 -94.5 rotated 90 0 run function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/present
execute if score #symbol de_fp_state matches 2 positioned 195.5 154.8 -29.2 rotated 180 0 run function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/present
execute if score #symbol de_fp_state matches 3 positioned 201.8 149.8 -12.5 rotated 90 0 run function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/present
execute if score #fireplace_fx de_ft_state matches 4.. run scoreboard players set #fireplace_fx de_ft_state 0
execute as @e[type=interaction,tag=de_ft_fireplace] at @s if data entity @s attack.player run function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/attack
execute as @e[type=interaction,tag=de_ft_fireplace] at @s if data entity @s interaction.player run function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/click
execute if score #stage de_ft_state matches 3 run function zbk_der_eisendrache:quest/bows/fire/trail/orb/tick
