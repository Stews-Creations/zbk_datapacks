# Sample before departure; landing elsewhere or advancing the waypoint revokes eligibility.
execute unless score @s id = #2 de_bow_owner run return run scoreboard players reset @s de_ft_jump
execute if entity @s[team=downed] run return run scoreboard players reset @s de_ft_jump
execute if entity @s[gamemode=spectator] run return run scoreboard players reset @s de_ft_jump
execute if entity @s[nbt={abilities:{flying:1b}}] run return run scoreboard players reset @s de_ft_jump
execute unless entity @s[nbt={OnGround:1b}] run return 0
scoreboard players reset @s de_ft_jump
execute if function zbk_der_eisendrache:quest/bows/fire/trail/checks/origin run scoreboard players operation @s de_ft_jump = #epoch de_ft_state
