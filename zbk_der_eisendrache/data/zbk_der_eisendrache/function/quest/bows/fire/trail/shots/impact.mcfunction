execute unless score @s de_ft_shot matches 1 run return 0
execute unless score #stage de_ft_state matches 1 run return 0
execute unless score @s id = #2 de_bow_owner run return 0
execute unless function zbk_der_eisendrache:quest/bows/fire/trail/checks/ready run return 0
execute if function zbk_der_eisendrache:quest/bows/fire/trail/checks/explosion run return 1
execute if score #symbol de_fp_state matches 1 if predicate zbk_der_eisendrache:fire_trail_fireplace_1 run return run function zbk_der_eisendrache:quest/bows/fire/trail/management/success
execute if score #symbol de_fp_state matches 2 if predicate zbk_der_eisendrache:fire_trail_fireplace_2 run return run function zbk_der_eisendrache:quest/bows/fire/trail/management/success
execute if score #symbol de_fp_state matches 3 if predicate zbk_der_eisendrache:fire_trail_fireplace_3 run return run function zbk_der_eisendrache:quest/bows/fire/trail/management/success
execute if predicate zbk_der_eisendrache:fire_trail_fireplace_1 run return 0
execute if predicate zbk_der_eisendrache:fire_trail_fireplace_2 run return 0
execute if predicate zbk_der_eisendrache:fire_trail_fireplace_3 run return 0
# Try the exact impact cell first, then slide down the approach side of the wall.
execute store result score #de_ft_ground temp run function zbk_der_eisendrache:quest/bows/fire/trail/landing/direct
execute if score #de_ft_ground temp matches 1 run return 1
execute rotated ~ 0 run return run function zbk_der_eisendrache:quest/bows/fire/trail/landing/wall
