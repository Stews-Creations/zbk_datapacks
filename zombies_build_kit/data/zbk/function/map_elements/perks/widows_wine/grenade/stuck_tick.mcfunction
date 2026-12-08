scoreboard players remove @s ww_fuse 1
scoreboard players operation #current_grenade_id grenade_id = @s grenade_id
# Block sticks retain the marker position. Mob sticks retain the last display position if the victim dies.
execute unless data entity @s data.ww_offset at @s as @e[type=item_display,tag=grenade_display] if score @s grenade_id = #current_grenade_id grenade_id run tp @s ~ ~ ~
execute if data entity @s data.ww_offset run function zbk:map_elements/perks/widows_wine/grenade/follow with entity @s data.ww_offset
execute if score @s ww_fuse matches ..0 run function zbk:map_elements/perks/widows_wine/grenade/detonate
