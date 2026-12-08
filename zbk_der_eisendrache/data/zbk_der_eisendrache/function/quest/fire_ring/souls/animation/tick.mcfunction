scoreboard players add @s de_fs_age 1
execute if score @s de_fs_age matches 200.. run return run kill @s
$execute unless entity @e[tag=de_fs_anchor_$(id)] run return run kill @s
$execute if entity @e[tag=de_fs_anchor_$(id),distance=..0.5] run return run function zbk_der_eisendrache:quest/fire_ring/souls/animation/arrive {id:$(id)}
$execute facing entity @e[tag=de_fs_anchor_$(id),limit=1] feet run tp @s ^ ^ ^0.45
execute at @s run particle minecraft:flame ~ ~ ~ 0.045 0.045 0.045 0.005 4 force @a[distance=..64]
execute at @s run particle minecraft:dust{color:[1.0,0.45,0.03],scale:0.8} ~ ~ ~ 0.06 0.06 0.06 0 6 force @a[distance=..64]
