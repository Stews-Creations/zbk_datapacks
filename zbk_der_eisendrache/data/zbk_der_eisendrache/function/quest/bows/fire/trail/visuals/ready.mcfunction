execute if score #stage de_ft_state matches 2.. run return 0
execute unless score @s id = #2 de_bow_owner run return 0
execute if entity @s[team=downed] run return 0
execute if entity @s[gamemode=spectator] run return 0
execute unless function zbk_der_eisendrache:quest/bows/fire/trail/checks/origin run return 0
execute anchored eyes positioned ^-0.3 ^-0.15 ^0.65 run function zbk_der_eisendrache:quest/bows/fire/trail/visuals/ready_ring
