execute unless entity @s[type=player,scores={id=1..}] run return 0
execute unless score #active zbk.de matches 1 run return run tellraw @s {text:"Select Der Eisendrache to use bow tests.",color:"yellow"}
execute at @s unless dimension minecraft:overworld run return 0
dialog show @s zbk_der_eisendrache:debug/bows/electric
