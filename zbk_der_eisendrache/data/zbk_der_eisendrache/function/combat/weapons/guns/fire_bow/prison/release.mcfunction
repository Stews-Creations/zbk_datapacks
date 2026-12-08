execute unless entity @s[tag=de_fire_held] run return 0
data merge entity @s {NoAI:0b,NoGravity:0b,Motion:[0.0d,0.0d,0.0d],fall_distance:0.0f}
execute if entity @s[tag=de_fire_restore_ai] run data modify entity @s NoAI set value 1b
execute if entity @s[tag=de_fire_restore_gravity] run data modify entity @s NoGravity set value 1b
tag @s remove de_fire_held
tag @s remove zbk.enemy_stunned
tag @s remove de_fire_restore_ai
tag @s remove de_fire_restore_gravity
scoreboard players reset @s de_fire_id
execute if entity @s[type=iron_golem,tag=panzer_ai,tag=!panzer_dying] unless entity @s[nbt={Health:0.0f}] run function zbk:bosses/panzer/model/animations/paired/walk
