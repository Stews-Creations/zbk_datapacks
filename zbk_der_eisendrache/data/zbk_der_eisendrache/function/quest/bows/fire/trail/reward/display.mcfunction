# Guaranteed quest reward, handled by normal core rotation, pickup and expiration.
summon item_display ~ ~0.5 ~ {Tags:["pickup_item","max_ammo","de_ft_reward","de_ft_reward_new"],item:{id:"minecraft:slime_ball",count:1,components:{"minecraft:item_model":"zbk:powerups/max_ammo"}},item_display:"fixed",brightness:{block:15,sky:15}}
scoreboard players operation @e[tag=de_ft_reward_new] de_ft_epoch = #epoch de_ft_state
tag @e[tag=de_ft_reward_new] remove de_ft_reward_new
