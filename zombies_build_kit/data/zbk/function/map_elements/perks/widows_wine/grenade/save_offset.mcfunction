# Preserve the actual grenade position, not the shifted collision search origin.
execute store result score #ww_hit stats run data get entity @s Pos[0] 1000
execute store result score #ww_target stats run data get entity @e[type=zombified_piglin,tag=ww_stick_target,limit=1] Pos[0] 1000
scoreboard players operation #ww_hit stats -= #ww_target stats
execute store result entity @s data.ww_offset.x double 0.001 run scoreboard players get #ww_hit stats
execute store result score #ww_hit stats run data get entity @s Pos[1] 1000
execute store result score #ww_target stats run data get entity @e[type=zombified_piglin,tag=ww_stick_target,limit=1] Pos[1] 1000
scoreboard players operation #ww_hit stats -= #ww_target stats
execute store result entity @s data.ww_offset.y double 0.001 run scoreboard players get #ww_hit stats
execute store result score #ww_hit stats run data get entity @s Pos[2] 1000
execute store result score #ww_target stats run data get entity @e[type=zombified_piglin,tag=ww_stick_target,limit=1] Pos[2] 1000
scoreboard players operation #ww_hit stats -= #ww_target stats
execute store result entity @s data.ww_offset.z double 0.001 run scoreboard players get #ww_hit stats
