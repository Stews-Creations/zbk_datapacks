scoreboard players add #epoch de_wolf_epoch 1
execute as @e[tag=de_wolf_slow] run function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/effects/release
kill @e[tag=de_wolf_runtime]
tag @e[tag=de_wolf_hit] remove de_wolf_hit
scoreboard players set #wolf_pending stats 0
