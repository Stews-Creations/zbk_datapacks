tag @s add de_fire_runtime
tag @s add de_fire_center
scoreboard players add #next de_fire_id 1
scoreboard players operation @s de_fire_id = #next de_fire_id
scoreboard players operation @s de_fire_owner = #fire_owner stats
scoreboard players operation @s de_fire_epoch = #epoch de_fire_epoch
scoreboard players set @s de_fire_age 0
scoreboard players add #fire_count stats 1
