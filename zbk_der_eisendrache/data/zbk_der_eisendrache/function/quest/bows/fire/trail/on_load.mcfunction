scoreboard objectives add de_ft_state dummy
scoreboard objectives add de_ft_shot dummy
scoreboard objectives add de_ft_epoch dummy
scoreboard objectives add de_ft_jump dummy
# Initialize new orb fields without resetting existing route progress on reload.
execute unless score #orb_state de_ft_state matches 0..5 run scoreboard players set #orb_state de_ft_state 0
execute unless score #orb_y de_ft_state matches 16500..18050 run scoreboard players set #orb_y de_ft_state 18050
execute unless score #orb_time de_ft_state matches 0.. run scoreboard players set #orb_time de_ft_state 0
execute unless score #arrow_y de_ft_state matches 16332..17300 run scoreboard players set #arrow_y de_ft_state 16332
