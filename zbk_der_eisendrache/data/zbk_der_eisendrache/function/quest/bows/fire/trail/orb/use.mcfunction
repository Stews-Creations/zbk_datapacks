execute unless function zbk_der_eisendrache:quest/bows/fire/trail/checks/ready run return 0
execute unless score #stage de_ft_state matches 3 run return 0
execute unless score @s id = #2 de_bow_owner run return 0
execute if entity @s[team=downed] run return 0
execute if entity @s[gamemode=spectator] run return 0
execute if score #orb_state de_ft_state matches 4 run return run function zbk_der_eisendrache:quest/bows/fire/trail/orb/pickup
execute unless score #orb_state de_ft_state matches 2 run return 0
scoreboard players set #orb_state de_ft_state 3
scoreboard players set #orb_time de_ft_state 0
kill @e[type=interaction,tag=de_ft_orb_target]
execute as @e[type=item_display,tag=de_fr_orb] run data merge entity @s {start_interpolation:0,interpolation_duration:30,transformation:{scale:[4.5f,4.5f,4.5f]}}
execute as @a at @s run playsound minecraft:block.fire.ambient master @s ~ ~ ~ 1 0.6
return 1
