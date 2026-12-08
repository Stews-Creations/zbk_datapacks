# Splash may execute as a victim; keep the explosion position while selecting its shooter.
execute unless score #active zbk.de matches 1 run return 0
execute unless score #gun_id stats matches 11 run return 0
execute as @a[scores={de_ft_shot=1}] if score @s id = #shooter_id stats run function zbk_der_eisendrache:quest/bows/fire/trail/checks/explosion
