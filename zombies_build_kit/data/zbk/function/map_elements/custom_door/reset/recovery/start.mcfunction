scoreboard players set #cd_repair_complete global 0
execute unless data entity @s data.saved_zone run return 0
scoreboard players set #cd_repair_complete global 1
data modify storage zbk:temp cd_repair set from entity @s data.saved_zone
scoreboard players set #cd_repaired global 0
function zbk:map_elements/custom_door/reset/recovery/prepare with storage zbk:temp cd_repair
