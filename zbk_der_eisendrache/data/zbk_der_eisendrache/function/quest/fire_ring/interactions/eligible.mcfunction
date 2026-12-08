# Run as the shooter; no position changes here, because the caller holds the ray sample.
execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #rock de_fr_stage matches 3 run return 0
execute unless score #2 de_bow_started matches 1 run return 0
execute unless score @s id matches 1.. run return 0
execute unless score @s id = #2 de_bow_owner run return 0
execute if entity @s[team=downed] run return 0
function zbk_der_eisendrache:quest/fire_ring/management/track_flight
execute unless entity @s[tag=de_fc_flight] run return 0
return 1
