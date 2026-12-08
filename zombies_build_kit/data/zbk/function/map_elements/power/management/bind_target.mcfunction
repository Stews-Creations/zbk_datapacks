# Register an existing lever without replacing its surrounding build.
execute unless entity @s[type=player] run return 0
execute unless dimension minecraft:overworld run return 0
scoreboard players set #power_bind_steps global 0
execute at @s anchored eyes positioned ^ ^ ^ run function zbk:map_elements/power/management/find_target
