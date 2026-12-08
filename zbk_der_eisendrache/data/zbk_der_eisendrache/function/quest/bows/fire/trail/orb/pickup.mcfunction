execute unless score #arrow_y de_ft_state matches 16332 run return 0
# Full arrow collected; durable handoff for the following ritual-box stage.
scoreboard players set #orb_state de_ft_state 5
kill @e[type=interaction,tag=de_ft_orb_target]
kill @e[type=item_display,tag=de_ft_full_arrow]
execute as @a at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.8 1.2
return 1
