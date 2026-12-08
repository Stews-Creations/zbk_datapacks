# Epoch invalidates unloaded attacks on their next loaded tick.
scoreboard players add #epoch de_fire_epoch 1
execute as @e[tag=de_fire_held] at @s run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/release
kill @e[tag=de_fire_runtime]
scoreboard players set #fire_pending stats 0
