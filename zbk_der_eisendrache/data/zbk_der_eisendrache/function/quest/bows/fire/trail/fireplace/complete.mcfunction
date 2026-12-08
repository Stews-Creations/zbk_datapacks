execute unless function zbk_der_eisendrache:quest/bows/fire/trail/checks/ready run return 0
execute unless score #stage de_ft_state matches 2 run return 0
execute unless score @s id = #2 de_bow_owner run return 0
execute if entity @s[team=downed] run return 0
execute if entity @s[gamemode=spectator] run return 0
scoreboard players set #stage de_ft_state 3
kill @e[type=interaction,tag=de_ft_fireplace]
particle minecraft:dust{color:[0.65,0.12,0.95],scale:1.1} ~ ~0.6 ~ 0.45 0.45 0.45 0 35 force @a[distance=..48]
execute as @a at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.8 1.3
function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/tick
return 1
