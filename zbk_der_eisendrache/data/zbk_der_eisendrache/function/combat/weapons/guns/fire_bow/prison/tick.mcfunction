scoreboard players operation #fire_link stats = @s de_fire_id
execute if score @s de_fire_age < @s de_fire_hold run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/check_victim
execute if score @s de_fire_age < @s de_fire_hold unless score #fire_victim stats matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/remove
execute if score @s de_fire_age < @s de_fire_hold run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/burn
execute if score @s de_fire_age = @s de_fire_hold run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/erupt
scoreboard players add @s de_fire_age 1
scoreboard players operation #fire_end stats = @s de_fire_hold
scoreboard players add #fire_end stats 20
execute if score @s de_fire_age >= #fire_end stats run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/remove
