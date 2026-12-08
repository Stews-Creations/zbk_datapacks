tag @s remove cd_repair_pending
scoreboard players set #cd_repaired global 0
function zbk:map_elements/custom_door/reset/recovery/start
tag @s add cd_repair_tried
execute if score #cd_repair_complete global matches 1 run scoreboard players operation @s cd_repair_pass = #cd_repair_run global
scoreboard players operation #cd_repair_total global += #cd_repaired global
execute if score #cd_repair_complete global matches 1 run scoreboard players add #cd_repair_doors global 1
