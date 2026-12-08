execute unless entity @s[tag=de_void_held] run return 0
data merge entity @s {NoAI:0b,NoGravity:0b,Motion:[0d,0d,0d]}
execute if entity @s[tag=de_void_restore_ai] run data modify entity @s NoAI set value 1b
execute if entity @s[tag=de_void_restore_gravity] run data modify entity @s NoGravity set value 1b
tag @s remove de_void_held
tag @s remove zbk.enemy_stunned
tag @s remove de_void_restore_ai
tag @s remove de_void_restore_gravity
scoreboard players reset @s de_void_id
