scoreboard players set #rock de_fr_fx 0
execute if score #rock de_fr_stage matches 1 run particle minecraft:small_flame 81.552 84.371 80.74 0.22 0.22 0.01 0.005 7 force
execute if score #rock de_fr_stage matches 3 as @e[type=item_display,tag=de_fr_orb] at @s run particle minecraft:flame ~ ~ ~ 1.1 1.1 1.1 0.025 20 force
execute if score #rock de_fr_stage matches 3 as @e[type=item_display,tag=de_fr_orb] at @s run particle minecraft:lava ~ ~ ~ 1 1 1 0.01 2 force
