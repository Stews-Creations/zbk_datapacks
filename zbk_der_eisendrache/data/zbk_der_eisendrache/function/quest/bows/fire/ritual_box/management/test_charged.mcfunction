# Operator shortcut: prepare the owner and full arrow, then enter the charged box phase.
execute unless entity @s[type=player] run return 0
execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score @s id matches 1.. run return 0
function zbk_der_eisendrache:quest/bows/fire/trail/management/test_arrow
scoreboard players set #souls de_fb_souls 15
function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/charged
