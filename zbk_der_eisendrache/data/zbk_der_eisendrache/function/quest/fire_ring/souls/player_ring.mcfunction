execute store result score #de_fs_ready temp run function zbk_der_eisendrache:quest/fire_ring/souls/ready
execute unless score #de_fs_ready temp matches 1 run return 0
execute unless score @s id matches 1.. run return 0
execute unless score @s id = #2 de_bow_owner run return 0
execute if entity @s[team=downed] run return 0
execute if entity @s[gamemode=spectator] run return 0
execute if items entity @s weapon.mainhand *[custom_data~{mob_immunity_tool:true}] run return 0
execute unless entity @s[nbt={OnGround:1b}] run return 0
execute if entity @s[tag=jump_pad_flying] run return 0
execute if score #1 de_fs_souls matches ..9 if predicate zbk_der_eisendrache:fire_circle_area_1 run return 1
execute if score #2 de_fs_souls matches ..9 if predicate zbk_der_eisendrache:fire_circle_area_2 run return 2
execute if score #3 de_fs_souls matches ..9 if predicate zbk_der_eisendrache:fire_circle_area_3 run return 3
return 0
