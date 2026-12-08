# Called at the victim/drop position with the authoritative credited killer ID.
execute unless score #de_fs_killer temp matches 1.. run return 0
execute unless score #de_fs_killer temp = #2 de_bow_owner run return 0
scoreboard players set #de_fs_ring temp 0
execute as @a if score @s id = #de_fs_killer temp at @s store result score #de_fs_ring temp run function zbk_der_eisendrache:quest/fire_ring/souls/player_ring
execute if score #de_fs_ring temp matches 1 run function zbk_der_eisendrache:quest/fire_ring/souls/collect {id:1}
execute if score #de_fs_ring temp matches 2 run function zbk_der_eisendrache:quest/fire_ring/souls/collect {id:2}
execute if score #de_fs_ring temp matches 3 run function zbk_der_eisendrache:quest/fire_ring/souls/collect {id:3}
