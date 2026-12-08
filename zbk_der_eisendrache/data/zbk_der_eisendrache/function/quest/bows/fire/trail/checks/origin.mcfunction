# Airborne shots retain the last grounded valid origin for this waypoint epoch.
execute if entity @s[nbt={abilities:{flying:1b}}] run return 0
execute unless entity @s[nbt={OnGround:1b}] if score @s de_ft_jump = #epoch de_ft_state run return 1
execute unless entity @s[nbt={OnGround:1b}] run return 0
execute if score #stage de_ft_state matches 1 if entity @e[type=marker,tag=de_ft_anchor,distance=..1] run return 1
execute if score #stage de_ft_state matches 1 if data storage zbk_der_eisendrache:fire_trail anchor run return 0
execute if score #symbol de_fp_state matches 1 if predicate zbk_der_eisendrache:fire_circle_area_2 run return 1
execute if score #symbol de_fp_state matches 2 if predicate zbk_der_eisendrache:fire_circle_area_3 run return 1
execute if score #symbol de_fp_state matches 3 if predicate zbk_der_eisendrache:fire_circle_area_1 run return 1
return 0
