scoreboard players add #next de_void_id 1
scoreboard players operation @s de_void_id = #next de_void_id
scoreboard players operation @s de_void_owner = #void_owner stats
scoreboard players operation @s de_void_epoch = #epoch de_void_epoch
scoreboard players set @s de_void_age 0
scoreboard players set @s de_void_hold 0
scoreboard players set @s de_void_mode 0
scoreboard players set @s de_void_kills 1
execute if score #void_charged stats matches 0 run scoreboard players set @s de_void_kills 3
