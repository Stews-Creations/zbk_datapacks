scoreboard players set #void_found stats 0
execute as @e[tag=de_void_held,distance=0..] if score @s de_void_id = #void_link stats unless entity @s[nbt={Health:0.0f}] run scoreboard players set #void_found stats 1
execute unless score #void_found stats matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/void_bow/skull/next
scoreboard players add @s de_void_hold 1
execute if score @s de_void_hold matches ..19 run return 0
execute as @e[tag=de_void_held,distance=0..] if score @s de_void_id = #void_link stats at @s run function zbk_der_eisendrache:combat/weapons/guns/void_bow/target/kill
function zbk_der_eisendrache:combat/weapons/guns/void_bow/skull/next
