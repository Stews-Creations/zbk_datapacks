scoreboard players add #orb_time de_ft_state 1
scoreboard players add #orb_y de_ft_state 10
execute at @e[type=item_display,tag=de_fr_orb,limit=1] run particle minecraft:flame ~ ~ ~ 1.5 1.5 1.5 0.04 12 force @a
execute if score #orb_time de_ft_state matches 30.. run function zbk_der_eisendrache:quest/bows/fire/trail/orb/burst
