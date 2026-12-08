execute unless score #active zbk.de matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/void_bow/effects/remove
execute unless score @s de_void_epoch = #epoch de_void_epoch run return run function zbk_der_eisendrache:combat/weapons/guns/void_bow/effects/remove
scoreboard players operation #void_owner stats = @s de_void_owner
scoreboard players set #void_online stats 0
execute as @a if score @s id = #void_owner stats run scoreboard players set #void_online stats 1
execute unless score #void_online stats matches 1 run return run function zbk_der_eisendrache:combat/weapons/guns/void_bow/effects/remove
scoreboard players add @s de_void_age 1
execute if entity @s[tag=de_void_portal] run return run function zbk_der_eisendrache:combat/weapons/guns/void_bow/portal/tick
execute if score @s de_void_age matches 120.. run return run function zbk_der_eisendrache:combat/weapons/guns/void_bow/effects/remove
function zbk_der_eisendrache:combat/weapons/guns/void_bow/skull/tick
