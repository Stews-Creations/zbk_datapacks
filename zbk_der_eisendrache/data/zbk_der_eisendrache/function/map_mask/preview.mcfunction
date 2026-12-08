execute unless entity @s[type=player] run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #active zbk.de matches 1 run return 0
scoreboard players set #preview de_fm 2400
tag @a remove de_mm_served
data modify storage zbk_der_eisendrache:map_mask views set value {}
tellraw @a {text:"Map mask preview enabled for everyone for two minutes. Use map_mask/preview to refresh or map_mask/hide to stop.",color:"green"}
