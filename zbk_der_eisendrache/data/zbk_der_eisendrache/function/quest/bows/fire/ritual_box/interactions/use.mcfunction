execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #orb_state de_ft_state matches 5 run return 0
execute unless entity @e[type=marker,tag=de_fb_marker,distance=..6] run return 0
execute unless score @s id matches 1.. run return 0
execute if entity @s[team=downed] run return 0
execute if entity @s[gamemode=spectator] run return 0
# Only the current Fire owner may interact; claiming also requires the original depositor.
execute unless score @s id = #2 de_bow_owner run return 0
execute if score #phase de_fb_state matches 4 if score @s id = #buyer de_fb_owner run return run function zbk_der_eisendrache:quest/bows/fire/ritual_box/reward/claim
execute if score #phase de_fb_state matches 0 run return run function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/activate
execute if score #phase de_fb_state matches 2 run function zbk_der_eisendrache:quest/bows/fire/ritual_box/interactions/offer
