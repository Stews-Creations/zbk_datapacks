scoreboard players set #fire_damage stats 12
scoreboard players operation #fire_owner stats = @s de_fire_owner
execute as @e[type=zombified_piglin,distance=..2.5] at @s run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/hit
execute as @e[type=wolf,distance=..2.5] at @s run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/hit
