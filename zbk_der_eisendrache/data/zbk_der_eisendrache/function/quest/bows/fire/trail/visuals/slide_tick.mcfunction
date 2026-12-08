execute store result score #de_ft_slide_y temp run data get entity @s Pos[1] 100
execute store result score #de_ft_target_y temp run data get entity @s data.target_y 100
execute if score #de_ft_slide_y temp <= #de_ft_target_y temp run return run kill @s
particle minecraft:flame ~ ~ ~ 0.12 0.12 0.12 0.01 5 force @a[distance=..48]
particle minecraft:dust{color:[1.0,0.3,0.02],scale:1.0} ~ ~ ~ 0.08 0.08 0.08 0 3 force @a[distance=..48]
tp @s ~ ~-0.35 ~
