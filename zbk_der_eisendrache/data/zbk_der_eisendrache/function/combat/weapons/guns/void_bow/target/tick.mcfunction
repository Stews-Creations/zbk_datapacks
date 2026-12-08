execute unless score #active zbk.de matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/void_bow/target/release
execute unless score @s de_void_epoch = #epoch de_void_epoch run return run function zbk_der_eisendrache:combat/weapons/guns/void_bow/target/release
scoreboard players operation #void_link stats = @s de_void_id
scoreboard players set #void_found stats 0
execute as @e[tag=de_void_skull,distance=0..,scores={de_void_mode=1}] if score @s de_void_id = #void_link stats if score @s de_void_epoch = #epoch de_void_epoch run scoreboard players set #void_found stats 1
execute unless score #void_found stats matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/void_bow/target/release
execute unless entity @s[tag=!immune_elements,tag=!immune_guns,tag=!immune_explosives,tag=!combat_ignore,tag=!turned_zombie,tag=!monkey_bomb_decoy,tag=!solo_down_decoy,tag=!panzer_ai] run return run function zbk_der_eisendrache:combat/weapons/guns/void_bow/target/release
data merge entity @s {NoAI:1b,NoGravity:1b,Motion:[0d,0d,0d]}
