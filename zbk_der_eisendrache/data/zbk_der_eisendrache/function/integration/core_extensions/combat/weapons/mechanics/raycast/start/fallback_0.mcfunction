# All map bow profiles use the shared raycast, including original and Electric.
execute unless score #active zbk.de matches 1 run return 0
execute unless score #gun_id stats matches 20..46 at @s anchored eyes positioned ^ ^ ^ rotated as @s run function zbk:combat/weapons/mechanics/raycast/raycast
function zbk:global/events/request/block
