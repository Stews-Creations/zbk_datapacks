# Complete ring charging and prepare the existing clock when its chunk loads.
execute unless entity @s[type=player] run return 0
execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score @s id matches 1.. run return 0
function zbk_der_eisendrache:quest/fire_ring/management/test_complete
function zbk_der_eisendrache:quest/bows/fire/symbols/management/finish_rings
tellraw @s {text:"All soul rings complete. Melee or right-click the revealed clock to see your fireplace symbol.",color:"gold"}
