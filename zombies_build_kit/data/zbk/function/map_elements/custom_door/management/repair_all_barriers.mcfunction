execute unless entity @s[type=player] run return 0
execute unless dimension minecraft:overworld run return 0
function zbk:map_elements/custom_door/reset/recovery/all_start
tellraw @s {text:"Door barrier recovery enabled. Loaded doors are checked one per tick; visit other areas to include their doors. Existing saved blocks and live terrain are preserved.",color:"gold"}
