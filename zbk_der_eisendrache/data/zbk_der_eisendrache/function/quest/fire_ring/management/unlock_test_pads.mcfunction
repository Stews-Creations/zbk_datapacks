# Use the normal unlock operation; do not change persistent pad configuration.
execute as @e[type=marker,tag=jp_start,tag=jp_locked] at @s run function zbk:map_elements/jump_pad/unlocking/unlock_execute
