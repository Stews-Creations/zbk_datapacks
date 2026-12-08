execute unless entity @s[type=player,scores={id=1..}] run return 0
execute unless score #active zbk.de matches 1 run return run tellraw @s {text:"Select Der Eisendrache to use bow tests.",color:"yellow"}
execute at @s unless dimension minecraft:overworld run return 0
$scoreboard players set #bow_debug_action temp $(id)
execute if score #bow_debug_action temp matches 1 at @s run return run function zbk_der_eisendrache:combat/weapons/guns/bow/give/main
execute if score #bow_debug_action temp matches 2 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/2
execute if score #bow_debug_action temp matches 3 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/3
execute if score #bow_debug_action temp matches 4 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/4
execute if score #bow_debug_action temp matches 5 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/5
execute if score #bow_debug_action temp matches 6 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/6
execute if score #bow_debug_action temp matches 7 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/7
execute if score #bow_debug_action temp matches 8 at @s run return run function zbk_der_eisendrache:combat/weapons/guns/electric_bow/give/main
execute if score #bow_debug_action temp matches 9 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/9
execute if score #bow_debug_action temp matches 10 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/10
execute if score #bow_debug_action temp matches 11 at @s run return run function zbk_der_eisendrache:combat/weapons/guns/bow/give/main
execute if score #bow_debug_action temp matches 12 at @s run return run function zbk_der_eisendrache:quest/bows/debug/fire_clock
execute if score #bow_debug_action temp matches 13 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/13
execute if score #bow_debug_action temp matches 14 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/14
execute if score #bow_debug_action temp matches 15 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/15
execute if score #bow_debug_action temp matches 16 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/16
execute if score #bow_debug_action temp matches 17 at @s run return run function zbk_der_eisendrache:quest/bows/debug/steps/17
execute if score #bow_debug_action temp matches 18 at @s run return run function zbk_der_eisendrache:quest/bows/fire/trail/management/test_fireplace
execute if score #bow_debug_action temp matches 19 at @s run return run function zbk_der_eisendrache:quest/bows/fire/trail/management/test_orb
execute if score #bow_debug_action temp matches 20 at @s run return run function zbk_der_eisendrache:quest/bows/fire/trail/management/test_arrow
execute if score #bow_debug_action temp matches 21 at @s run return run function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/test_charged
execute if score #bow_debug_action temp matches 22 at @s run return run function zbk_der_eisendrache:quest/fire_ring/management/show_all
execute if score #bow_debug_action temp matches 23 at @s run return run function zbk_der_eisendrache:quest/fire_ring/management/hide_preview
execute if score #bow_debug_action temp matches 24 at @s run return run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/give/main
return 0
