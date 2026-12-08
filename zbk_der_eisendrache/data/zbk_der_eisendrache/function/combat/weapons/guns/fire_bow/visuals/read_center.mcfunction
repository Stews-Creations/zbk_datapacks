scoreboard players set #fire_found stats 1
scoreboard players operation #fire_visual_age stats = @s de_fire_age
# Panzer's longer hold uses the same rise/eruption poses.
execute if score @s de_fire_age >= @s de_fire_hold run scoreboard players operation #fire_visual_age stats -= @s de_fire_hold
execute if score @s de_fire_age >= @s de_fire_hold run scoreboard players add #fire_visual_age stats 60
execute if score @s de_fire_age < @s de_fire_hold if score @s de_fire_age matches 13.. run scoreboard players set #fire_visual_age stats 12
