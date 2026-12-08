execute if score #orb_state de_ft_state matches 4.. run return run function zbk_der_eisendrache:quest/bows/fire/trail/orb/arrow_tick
# Lower the castle orb over 54 ticks; persistent height also drives reconstruction.
execute if score #orb_state de_ft_state matches 0 run scoreboard players set #orb_state de_ft_state 1
execute if score #orb_state de_ft_state matches 1 run scoreboard players remove #orb_y de_ft_state 25
execute if score #orb_y de_ft_state matches ..16700 run scoreboard players set #orb_y de_ft_state 16700
execute if score #orb_state de_ft_state matches 1 if score #orb_y de_ft_state matches 16700 run scoreboard players set #orb_state de_ft_state 2
execute if score #orb_state de_ft_state matches 2 run scoreboard players set #orb_y de_ft_state 16700
execute if score #orb_state de_ft_state matches 2 run tp @e[type=interaction,tag=de_ft_orb_target] 159.5 165.5 -57.5
execute store result storage zbk_der_eisendrache:fire_trail orb.y double 0.01 run scoreboard players get #orb_y de_ft_state
execute as @e[type=item_display,tag=de_fr_orb] run function zbk_der_eisendrache:quest/bows/fire/trail/orb/position with storage zbk_der_eisendrache:fire_trail orb
execute unless loaded 159 167 -58 run return 0
execute if score #orb_state de_ft_state matches 2 unless entity @e[type=interaction,tag=de_ft_orb_target] positioned 159.5 165.5 -57.5 summon interaction run function zbk_der_eisendrache:quest/bows/fire/trail/orb/configure
execute as @e[type=interaction,tag=de_ft_orb_target] at @s if data entity @s attack.player run function zbk_der_eisendrache:quest/bows/fire/trail/orb/attack
execute as @e[type=interaction,tag=de_ft_orb_target] at @s if data entity @s interaction.player run function zbk_der_eisendrache:quest/bows/fire/trail/orb/click
execute if score #orb_state de_ft_state matches 3 run function zbk_der_eisendrache:quest/bows/fire/trail/orb/rise
