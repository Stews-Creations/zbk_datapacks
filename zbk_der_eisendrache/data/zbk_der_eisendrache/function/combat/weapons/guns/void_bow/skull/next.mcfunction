scoreboard players remove @s de_void_kills 1
scoreboard players set @s de_void_mode 0
scoreboard players set @s de_void_hold 0
execute if score @s de_void_kills matches ..0 run function zbk_der_eisendrache:combat/weapons/guns/void_bow/effects/remove
