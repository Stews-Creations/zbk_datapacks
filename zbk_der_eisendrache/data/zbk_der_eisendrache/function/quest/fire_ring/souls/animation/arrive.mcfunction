particle minecraft:flame ~ ~ ~ 0.16 0.12 0.16 0.01 10 force
$execute if data entity @s data{final:1b} if score #$(id) de_fs_stage matches 1 run function zbk_der_eisendrache:quest/fire_ring/souls/launch/$(id)
kill @s
