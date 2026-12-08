$scoreboard players set #cd_min_x global $(min_x)
$scoreboard players set #cd_min_y global $(min_y)
$scoreboard players set #cd_min_z global $(min_z)
$scoreboard players set #cd_max_x global $(max_x)
$scoreboard players set #cd_max_y global $(max_y)
$scoreboard players set #cd_max_z global $(max_z)
$scoreboard players set #cd_off_x global $(storage_x)
$scoreboard players set #cd_off_y global $(storage_y)
$scoreboard players set #cd_off_z global $(storage_z)
scoreboard players operation #cd_off_x global -= #cd_min_x global
scoreboard players operation #cd_off_y global -= #cd_min_y global
scoreboard players operation #cd_off_z global -= #cd_min_z global
# Scan the saved bounds without invoking normal door clearing.
scoreboard players operation #cd_loop_y global = #cd_min_y global
function zbk:map_elements/custom_door/reset/recovery/scan_y
execute unless score #cd_repair_all global matches 1 run tellraw @a[distance=..12] [{text:"Door snapshot: recovered ",color:"gold"},{score:{name:"#cd_repaired",objective:"global"}},{text:" barrier blocks. Reload, then test opening this door again."}]
