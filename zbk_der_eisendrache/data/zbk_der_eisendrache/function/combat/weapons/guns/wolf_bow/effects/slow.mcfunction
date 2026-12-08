attribute @s minecraft:movement_speed modifier remove zbk_der_eisendrache:wolf_slow
attribute @s minecraft:movement_speed modifier add zbk_der_eisendrache:wolf_slow -0.65 add_multiplied_total
tag @s add de_wolf_slow
scoreboard players set @s de_wolf_age 40
scoreboard players operation @s de_wolf_owner = #wolf_owner stats
scoreboard players operation @s de_wolf_epoch = #epoch de_wolf_epoch
