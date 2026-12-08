scoreboard players set #fire_victim stats 0
execute as @e[tag=de_fire_held,distance=0..] if score @s de_fire_id = #fire_link stats unless entity @s[nbt={Health:0.0f}] run scoreboard players set #fire_victim stats 1
