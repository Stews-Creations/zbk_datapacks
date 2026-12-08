execute if entity @s[tag=zbk.enemy_stunned] run return 0
execute if entity @s[nbt={NoAI:1b}] run tag @s add de_void_restore_ai
execute if entity @s[nbt={NoGravity:1b}] run tag @s add de_void_restore_gravity
scoreboard players operation @s de_void_id = #void_link stats
scoreboard players operation @s de_void_owner = #void_owner stats
scoreboard players operation @s de_void_epoch = #epoch de_void_epoch
tag @s add de_void_held
tag @s add zbk.enemy_stunned
data merge entity @s {NoAI:1b,NoGravity:1b,Motion:[0d,0d,0d]}
execute as @e[tag=de_void_skull,distance=0..] if score @s de_void_id = #void_link stats run scoreboard players set @s de_void_mode 1
execute as @e[tag=de_void_skull,distance=0..] if score @s de_void_id = #void_link stats run scoreboard players set @s de_void_hold 0
