# Require the linked skull to reach this victim's head, not merely its feet radius.
scoreboard players set #void_close stats 0
execute anchored eyes positioned ^ ^ ^ as @e[tag=de_void_skull,distance=..0.6] if score @s de_void_id = #void_link stats run scoreboard players set #void_close stats 1
execute unless score #void_close stats matches 1 run return 0
execute if entity @s[tag=zbk.enemy_stunned] run return 0
function zbk_der_eisendrache:combat/weapons/guns/void_bow/target/capture
scoreboard players set #void_captured stats 1
