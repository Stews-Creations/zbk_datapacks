# Collect the full quest arrow and prepare the fixed Fire ritual box for testing.
execute unless entity @s[type=player] run return 0
execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score @s id matches 1.. run return 0
function zbk_der_eisendrache:quest/bows/fire/trail/management/test_orb
scoreboard players set #orb_state de_ft_state 4
scoreboard players set #arrow_y de_ft_state 16332
function zbk_der_eisendrache:quest/bows/fire/trail/orb/pickup
kill @e[type=item_display,tag=de_fr_orb]
tp @s 180.5 135.375 -100.6875 -90 0
function zbk_der_eisendrache:quest/bows/fire/ritual_box/on_tick
