execute as @e[tag=de_fr_rock] run data modify entity @s item.components."minecraft:item_model" set value "zbk_der_eisendrache:quest/bows/fire/rocket_rock"
execute as @e[tag=de_fr_rock] run data remove entity @s brightness
execute as @e[tag=de_fr_rock] run data merge entity @s {Glowing:0b}
execute unless score #rock de_fr_stage matches 1 run kill @e[tag=de_fr_inset]
execute if score #rock de_fr_stage matches 1 if loaded 81 83 81 unless entity @e[tag=de_fr_inset] run function zbk_der_eisendrache:quest/bows/fire/rocket_rock/display/inset
scoreboard players operation @e[tag=de_fr_rock] de_fr_stage = #rock de_fr_stage
