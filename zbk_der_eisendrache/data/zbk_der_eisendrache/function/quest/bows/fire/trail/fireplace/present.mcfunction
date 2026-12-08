execute if score #orb_state de_ft_state matches 4.. run return 0
execute unless loaded ~ ~ ~ run return 0
execute if score #fireplace_fx de_ft_state matches 4.. run particle minecraft:dust{color:[0.65,0.12,0.95],scale:0.9} ~ ~0.6 ~ 0.35 0.45 0.35 0 7 force @a[distance=..48]
execute if score #fireplace_fx de_ft_state matches 4.. run particle minecraft:witch ~ ~0.6 ~ 0.3 0.35 0.3 0 2 force @a[distance=..48]
execute if score #stage de_ft_state matches 2 unless entity @e[type=interaction,tag=de_ft_fireplace] summon interaction run function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/configure
execute if score #stage de_ft_state matches 3 unless entity @e[type=item_display,tag=de_ft_fireplace_arrow] positioned ~ ~0.6 ~ summon item_display run function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/arrow
