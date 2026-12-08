execute if score #fire_count stats matches 24.. run return 0
execute if entity @s[tag=zbk.enemy_stunned] run return 0
execute if entity @s[tag=de_fire_held] run return 0
execute unless predicate zbk:behavior/grounded run return 0
execute if data entity @s {Health:0.0f} run return 0
execute if data entity @s active_effects[{id:"minecraft:levitation"}] run return 0
execute if entity @s[nbt={NoAI:1b}] run tag @s add de_fire_restore_ai
execute if entity @s[nbt={NoGravity:1b}] run tag @s add de_fire_restore_gravity
tag @s add de_fire_held
tag @s add zbk.enemy_stunned
data merge entity @s {NoAI:1b,NoGravity:1b,Motion:[0.0d,0.0d,0.0d],fall_distance:0.0f}
scoreboard players set #fire_hold stats 60
execute if entity @s[tag=panzer_ai] run scoreboard players set #fire_hold stats 100
execute if entity @s[tag=panzer_ai] run function zbk:bosses/panzer/attacks/shared/stun
execute summon marker run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/configure
scoreboard players operation @s de_fire_id = #next de_fire_id
