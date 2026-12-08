execute unless entity @s[type=player] run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #active zbk.de matches 1 run return 0
function zbk_der_eisendrache:map_mask/scan/start
function zbk_der_eisendrache:map_mask/preview
tellraw @s {text:"Scanning connected ground from all three rings. Green particles show saved surfaces to all nearby players. Approach unloaded routes to continue the scan.",color:"green"}
