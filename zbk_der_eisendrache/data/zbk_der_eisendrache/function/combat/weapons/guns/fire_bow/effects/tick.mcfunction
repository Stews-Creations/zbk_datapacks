execute unless score #active zbk.de matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/remove
execute unless score @s de_fire_epoch = #epoch de_fire_epoch run return run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/remove
scoreboard players operation #fire_owner stats = @s de_fire_owner
scoreboard players set #fire_online stats 0
execute as @a if score @s id = #fire_owner stats run scoreboard players set #fire_online stats 1
execute unless score #fire_online stats matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/remove
execute if score @s de_fire_mode matches 0 run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/burn_tick
execute if score @s de_fire_mode matches 1 run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/tick
