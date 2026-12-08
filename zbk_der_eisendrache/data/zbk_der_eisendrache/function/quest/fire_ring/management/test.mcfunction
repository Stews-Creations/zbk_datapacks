# Operator shortcut, run as the testing player in chat.
execute unless entity @s[type=player] run return 0
execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score @s id matches 1.. run return 0
function zbk_der_eisendrache:quest/bows/binding/management/unbind
scoreboard players operation #2 de_bow_owner = @s id
scoreboard players set #2 de_bow_started 1
scoreboard players set #rock de_fr_stage 3
function zbk_der_eisendrache:quest/fire_ring/initialize
scoreboard players set #test_unlock de_fc_done 1
scoreboard players add @s player_points 5000
function zbk_der_eisendrache:combat/weapons/guns/bow/give/main
function zbk_der_eisendrache:quest/fire_ring/management/unlock_test_pads
tellraw @s {text:"Fire circles ready. Added 5,000 points. Jump pads unlock as their chunks load. Shoot with the Base Bow during a ride.",color:"gold"}
