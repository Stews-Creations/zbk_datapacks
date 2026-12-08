# Keep the grenade marker as executor/owner, but explode at its visible attachment.
# Marker position is the fallback if its display has already been removed.
data modify storage zbk:widows blast.x set from entity @s Pos[0]
data modify storage zbk:widows blast.y set from entity @s Pos[1]
data modify storage zbk:widows blast.z set from entity @s Pos[2]
execute as @e[type=item_display,tag=grenade_display] if score @s grenade_id = #current_grenade_id grenade_id run function zbk:map_elements/perks/widows_wine/grenade/blast_position
function zbk:map_elements/perks/widows_wine/grenade/explode_at with storage zbk:widows blast
