# The revealed clock symbol relights one completed ring; soul progress stays intact.
scoreboard players set #de_fc_lit temp 0
execute if score #total de_fs_stage matches 3 if score #revealed de_fp_state matches 1 if score #symbol de_fp_state matches 1 run scoreboard players set #de_fc_lit temp 2
execute if score #total de_fs_stage matches 3 if score #revealed de_fp_state matches 1 if score #symbol de_fp_state matches 2 run scoreboard players set #de_fc_lit temp 3
execute if score #total de_fs_stage matches 3 if score #revealed de_fp_state matches 1 if score #symbol de_fp_state matches 3 run scoreboard players set #de_fc_lit temp 1
scoreboard players set #de_fc_cool temp 0
execute if score #1 de_fs_souls matches 10.. unless score #de_fc_lit temp matches 1 run scoreboard players set #de_fc_cool temp 1
execute if score #de_fc_cool temp matches 1 as @e[type=item_display,tag=de_fc_1,tag=!de_fc_cooled] run data modify entity @s item.components."minecraft:custom_model_data" set value {colors:[7557683]}
execute if score #de_fc_cool temp matches 1 run tag @e[type=item_display,tag=de_fc_1,tag=!de_fc_cooled] add de_fc_cooled
execute if score #de_fc_cool temp matches 0 as @e[type=item_display,tag=de_fc_1,tag=de_fc_cooled] run data remove entity @s item.components."minecraft:custom_model_data"
execute if score #de_fc_cool temp matches 0 run tag @e[type=item_display,tag=de_fc_1,tag=de_fc_cooled] remove de_fc_cooled
scoreboard players set #de_fc_cool temp 0
execute if score #2 de_fs_souls matches 10.. unless score #de_fc_lit temp matches 2 run scoreboard players set #de_fc_cool temp 1
execute if score #de_fc_cool temp matches 1 as @e[type=item_display,tag=de_fc_2,tag=!de_fc_cooled] run data modify entity @s item.components."minecraft:custom_model_data" set value {colors:[7557683]}
execute if score #de_fc_cool temp matches 1 run tag @e[type=item_display,tag=de_fc_2,tag=!de_fc_cooled] add de_fc_cooled
execute if score #de_fc_cool temp matches 0 as @e[type=item_display,tag=de_fc_2,tag=de_fc_cooled] run data remove entity @s item.components."minecraft:custom_model_data"
execute if score #de_fc_cool temp matches 0 run tag @e[type=item_display,tag=de_fc_2,tag=de_fc_cooled] remove de_fc_cooled
scoreboard players set #de_fc_cool temp 0
execute if score #3 de_fs_souls matches 10.. unless score #de_fc_lit temp matches 3 run scoreboard players set #de_fc_cool temp 1
execute if score #de_fc_cool temp matches 1 as @e[type=item_display,tag=de_fc_3,tag=!de_fc_cooled] run data modify entity @s item.components."minecraft:custom_model_data" set value {colors:[7557683]}
execute if score #de_fc_cool temp matches 1 run tag @e[type=item_display,tag=de_fc_3,tag=!de_fc_cooled] add de_fc_cooled
execute if score #de_fc_cool temp matches 0 as @e[type=item_display,tag=de_fc_3,tag=de_fc_cooled] run data remove entity @s item.components."minecraft:custom_model_data"
execute if score #de_fc_cool temp matches 0 run tag @e[type=item_display,tag=de_fc_3,tag=de_fc_cooled] remove de_fc_cooled
