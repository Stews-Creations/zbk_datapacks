scoreboard players set @s de_ft_shot 0
execute unless function zbk_der_eisendrache:quest/bows/fire/trail/checks/ready run return 0
execute if score #stage de_ft_state matches 2.. run return 0
execute unless score @s id matches 1.. run return 0
execute unless score @s id = #2 de_bow_owner run return 0
execute if entity @s[team=downed] run return 0
execute if entity @s[gamemode=spectator] run return 0
scoreboard players set #de_ft_weapon temp -1
scoreboard players set #de_ft_ammo temp 0
execute if score @s active_weapon matches 0 run scoreboard players operation #de_ft_weapon temp = @s gun_1
execute if score @s active_weapon matches 0 run scoreboard players operation #de_ft_ammo temp = @s ammo_1
execute if score @s active_weapon matches 1 run scoreboard players operation #de_ft_weapon temp = @s gun_2
execute if score @s active_weapon matches 1 run scoreboard players operation #de_ft_ammo temp = @s ammo_2
execute if score @s active_weapon matches 2 run scoreboard players operation #de_ft_weapon temp = @s gun_3
execute if score @s active_weapon matches 2 run scoreboard players operation #de_ft_ammo temp = @s ammo_3
execute unless score #de_ft_weapon temp matches 11 run return 0
execute unless score #de_ft_ammo temp matches 1.. run return 0
execute store result score #de_ft_origin temp run function zbk_der_eisendrache:quest/bows/fire/trail/checks/origin
execute unless score #de_ft_origin temp matches 1 run return 0
execute if score #stage de_ft_state matches 0 run scoreboard players set #shots de_ft_state 0
scoreboard players set #stage de_ft_state 1
scoreboard players operation #owner de_ft_state = @s id
# Reserve eligibility only; valid landings commit the quest shot.
scoreboard players set @s de_ft_shot 1
