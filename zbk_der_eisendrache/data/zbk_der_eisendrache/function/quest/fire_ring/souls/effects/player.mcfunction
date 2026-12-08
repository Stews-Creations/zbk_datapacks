execute store result score #de_fs_ring temp run function zbk_der_eisendrache:quest/fire_ring/souls/player_ring
execute unless score #de_fs_ring temp matches 1..3 run return 0
particle minecraft:small_flame ~ ~0.15 ~ 0.35 0.06 0.35 0.005 5 force @a[distance=..40]
particle minecraft:dust{color:[1.0,0.35,0.02],scale:0.7} ~ ~0.1 ~ 0.45 0.02 0.45 0 4 force @a[distance=..40]
