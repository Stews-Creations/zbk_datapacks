# Operator shortcut: all airborne targets hit, soul collection still empty.
execute unless entity @s[type=player] run return 0
execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score @s id matches 1.. run return 0
function zbk_der_eisendrache:quest/fire_ring/management/test
scoreboard players set #1 de_fc_done 1
scoreboard players set #2 de_fc_done 1
scoreboard players set #3 de_fc_done 1
scoreboard players set #total de_fc_done 3
function zbk_der_eisendrache:quest/fire_ring/management/tick
tellraw @s {text:"All three rings hit. Stand inside a ring and kill 10 zombies to send its fire charge to the castle orb.",color:"gold"}
