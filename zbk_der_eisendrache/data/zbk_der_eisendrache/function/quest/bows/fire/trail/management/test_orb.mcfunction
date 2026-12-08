# Skip directly to the post-fireplace descent, retaining the normal owner gates.
execute unless entity @s[type=player] run return 0
execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score @s id matches 1.. run return 0
function zbk_der_eisendrache:quest/bows/fire/trail/management/test_fireplace
execute positioned 195.5 154.8 -29.2 run function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/complete
tp @s 159.5 163 -61.5 0 -45
