scoreboard objectives add de_fb_state dummy
scoreboard objectives add de_fb_souls dummy
scoreboard objectives add de_fb_time dummy
scoreboard objectives add de_fb_owner dummy
scoreboard objectives add de_fb_slot dummy
scoreboard objectives add de_fb_tier dummy
scoreboard objectives add de_fb_elem dummy
scoreboard objectives add de_fb_ammo dummy
execute unless score #phase de_fb_state matches 0..5 run scoreboard players set #phase de_fb_state 0
execute unless score #souls de_fb_souls matches 0..15 run scoreboard players set #souls de_fb_souls 0
