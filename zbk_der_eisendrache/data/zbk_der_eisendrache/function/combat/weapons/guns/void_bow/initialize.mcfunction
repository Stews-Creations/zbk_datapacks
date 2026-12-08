scoreboard players add #epoch de_void_epoch 1
execute as @e[tag=de_void_held] run function zbk_der_eisendrache:combat/weapons/guns/void_bow/target/release
kill @e[tag=de_void_runtime]
scoreboard players set #void_pending stats 0
