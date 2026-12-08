tag @s add de_ft_runtime
tag @s add de_ft_orb_target
scoreboard players operation @s de_ft_epoch = #epoch de_ft_state
data merge entity @s {width:3f,height:3f,response:1b}
execute if score #orb_state de_ft_state matches 4 run data merge entity @s {width:1f,height:1f}
