execute unless score #active zbk.de matches 1 run return 0
execute unless score #rock de_fr_stage matches 1 run return 0
execute unless score #rock de_fr_timer matches 1.. run return 0
execute if entity @s[team=downed] run return 0
execute unless predicate zbk_der_eisendrache:fire_rocket_rock run return 0
execute unless score #2 de_bow_started matches 1 run return 0
execute unless score @s id matches 1.. run return 0
execute unless score @s id = #2 de_bow_owner run return 0
scoreboard players set #de_fr_weapon temp -1
execute if score @s active_weapon matches 0 run scoreboard players operation #de_fr_weapon temp = @s gun_1
execute if score @s active_weapon matches 1 run scoreboard players operation #de_fr_weapon temp = @s gun_2
execute if score @s active_weapon matches 2 run scoreboard players operation #de_fr_weapon temp = @s gun_3
execute unless score #de_fr_weapon temp matches 11 run return 0
function zbk_der_eisendrache:quest/bows/fire/rocket_rock/sequence/launch
scoreboard players set @s raycast_distance 10001
return 1
