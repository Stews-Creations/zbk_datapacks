kill @e[type=item_display,tag=de_fr_orb]
execute unless score #orb_state de_ft_state matches 4 run return 0
execute unless loaded 159 163 -58 run return 0
execute if score #arrow_y de_ft_state matches 16333.. run scoreboard players remove #arrow_y de_ft_state 20
execute if score #arrow_y de_ft_state matches ..16331 run scoreboard players set #arrow_y de_ft_state 16332
execute store result storage zbk_der_eisendrache:fire_trail arrow.y double 0.01 run scoreboard players get #arrow_y de_ft_state
execute unless entity @e[type=item_display,tag=de_ft_full_arrow] positioned 159.5 163.32 -57.5 summon item_display run function zbk_der_eisendrache:quest/bows/fire/trail/orb/arrow
execute if score #arrow_y de_ft_state matches 16332 unless entity @e[type=interaction,tag=de_ft_orb_target] positioned 159.5 163 -57.5 summon interaction run function zbk_der_eisendrache:quest/bows/fire/trail/orb/configure
execute as @e[type=interaction,tag=de_ft_orb_target] unless entity @s[nbt={width:1f,height:1f}] run data merge entity @s {width:1f,height:1f}
execute as @e[type=item_display,tag=de_ft_full_arrow] run function zbk_der_eisendrache:quest/bows/fire/trail/orb/arrow_position with storage zbk_der_eisendrache:fire_trail arrow
execute at @e[type=item_display,tag=de_ft_full_arrow] run particle minecraft:small_flame ~ ~0.3 ~ 0.15 0.35 0.15 0.005 2 force @a[distance=..48]
execute at @e[type=item_display,tag=de_ft_full_arrow] run particle minecraft:dust{color:[1.0,0.35,0.02],scale:0.6} ~ ~0.25 ~ 0.2 0.3 0.2 0 2 force @a[distance=..48]
execute as @e[type=interaction,tag=de_ft_orb_target] at @s if data entity @s attack.player run function zbk_der_eisendrache:quest/bows/fire/trail/orb/attack
execute as @e[type=interaction,tag=de_ft_orb_target] at @s if data entity @s interaction.player run function zbk_der_eisendrache:quest/bows/fire/trail/orb/click
