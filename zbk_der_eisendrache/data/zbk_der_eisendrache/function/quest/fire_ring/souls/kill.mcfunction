# Fire rings accept any zombified piglin, including spawn eggs outside a match.
execute unless entity @s[type=minecraft:zombified_piglin] run return 0
execute if entity @s[tag=de_fs_kill_reported] run return 0
tag @s add de_fs_kill_reported
scoreboard players operation #de_fs_killer temp = #map_killer temp
function zbk_der_eisendrache:quest/fire_ring/souls/accept
