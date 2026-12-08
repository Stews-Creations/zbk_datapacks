execute store result storage zbk_der_eisendrache:fire_trail query.x int 1 run data get entity @s Pos[0]
execute store result storage zbk_der_eisendrache:fire_trail query.y int 1 run data get entity @s Pos[1]
execute store result storage zbk_der_eisendrache:fire_trail query.z int 1 run data get entity @s Pos[2]
data modify storage zbk_der_eisendrache:fire_trail slide_origin.x set from entity @s Pos[0]
data modify storage zbk_der_eisendrache:fire_trail slide_origin.y set from entity @s Pos[1]
data modify storage zbk_der_eisendrache:fire_trail slide_origin.z set from entity @s Pos[2]
kill @s
