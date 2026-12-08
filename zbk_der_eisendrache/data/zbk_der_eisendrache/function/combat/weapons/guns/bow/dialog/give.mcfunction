scoreboard players operation #bow_dialog stats = @s de_bow_give
scoreboard players set @s de_bow_give 0
scoreboard players enable @s de_bow_give
execute unless score #active zbk.de matches 1 run return run tellraw @s {"text":"Select Der Eisendrache to equip these bows.","color":"yellow"}
execute if score #bow_dialog stats matches 1 run function zbk_der_eisendrache:combat/weapons/guns/electric_bow/give/main
execute if score #bow_dialog stats matches 2 run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/give/main
execute if score #bow_dialog stats matches 3 run function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/give/main
execute if score #bow_dialog stats matches 4 run function zbk_der_eisendrache:combat/weapons/guns/void_bow/give/main
execute if score #bow_dialog stats matches 5 run function zbk_der_eisendrache:combat/weapons/guns/bow/give/main
