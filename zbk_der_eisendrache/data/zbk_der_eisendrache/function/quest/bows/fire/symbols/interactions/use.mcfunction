execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #total de_fs_stage matches 3 run return 0
execute unless score #clock de_fq_stage matches 2 run return 0
execute unless score @s id matches 1.. run return 0
execute unless score @s id = #2 de_bow_owner run return 0
execute if entity @s[team=downed] run return 0
execute if entity @s[gamemode=spectator] run return 0
execute positioned 158.55 168.5 -110.5 unless entity @s[distance=..4.5] run return 0
execute if score #symbol de_fp_state matches 1..3 run return 0
execute store result score #symbol de_fp_state run random value 1..3
function zbk_der_eisendrache:quest/bows/fire/symbols/animation/start
return 1
