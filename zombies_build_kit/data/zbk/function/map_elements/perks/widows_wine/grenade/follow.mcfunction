# Passenger relation identifies the exact zombie; only the display uses the impact offset.
$execute on vehicle at @s positioned ~$(x) ~$(y) ~$(z) as @e[type=item_display,tag=grenade_display] if score @s grenade_id = #current_grenade_id grenade_id run tp @s ~ ~ ~
