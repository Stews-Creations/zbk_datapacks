# Capture once at release, before the shot is dispatched. Never reuse a prior release.
scoreboard players set @s de_fc_shot 0
scoreboard players set #de_fc_weapon temp -1
scoreboard players set #de_fc_ammo temp 0
execute if score @s active_weapon matches 0 run scoreboard players operation #de_fc_weapon temp = @s gun_1
execute if score @s active_weapon matches 0 run scoreboard players operation #de_fc_ammo temp = @s ammo_1
execute if score @s active_weapon matches 1 run scoreboard players operation #de_fc_weapon temp = @s gun_2
execute if score @s active_weapon matches 1 run scoreboard players operation #de_fc_ammo temp = @s ammo_2
execute if score @s active_weapon matches 2 run scoreboard players operation #de_fc_weapon temp = @s gun_3
execute if score @s active_weapon matches 2 run scoreboard players operation #de_fc_ammo temp = @s ammo_3
execute unless score #de_fc_weapon temp matches 11 run return 0
execute unless score #de_fc_ammo temp matches 1.. run return 0
execute store result score @s de_fc_shot run function zbk_der_eisendrache:quest/fire_ring/interactions/eligible
