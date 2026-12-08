execute as @e[tag=de_ft_reward] unless score @s de_ft_epoch = #epoch de_ft_state run kill @s
execute as @e[tag=de_ft_runtime] unless score @s de_ft_epoch = #epoch de_ft_state run kill @s
execute unless function zbk_der_eisendrache:quest/bows/fire/trail/checks/ready run return 0
execute if score #stage de_ft_state matches 2.. run return run function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/tick
execute as @a at @s run function zbk_der_eisendrache:quest/bows/fire/trail/checks/track_jump
scoreboard players add #glow de_ft_state 1
execute if score #glow de_ft_state matches 4.. as @a at @s run function zbk_der_eisendrache:quest/bows/fire/trail/visuals/ready
execute if score #glow de_ft_state matches 4.. run scoreboard players set #glow de_ft_state 0
execute unless score #stage de_ft_state matches 1 run return 0
execute unless score #owner de_ft_state = #2 de_bow_owner run return run function zbk_der_eisendrache:quest/bows/fire/trail/management/fail
execute as @a[team=downed] if score @s id = #owner de_ft_state run function zbk_der_eisendrache:quest/bows/fire/trail/management/fail
execute unless score #stage de_ft_state matches 1 run return 0
execute unless entity @e[tag=de_ft_anchor] if data storage zbk_der_eisendrache:fire_trail anchor run function zbk_der_eisendrache:quest/bows/fire/trail/anchor/restore with storage zbk_der_eisendrache:fire_trail anchor
execute as @e[tag=de_ft_shard] at @s run function zbk_der_eisendrache:quest/bows/fire/trail/visuals/tick
execute as @e[tag=de_ft_anchor] at @s run particle minecraft:small_flame ~ ~0.3 ~ 0.45 0.35 0.45 0.01 3 force @a[distance=..48]
execute as @e[type=marker,tag=de_ft_slide] at @s run function zbk_der_eisendrache:quest/bows/fire/trail/visuals/slide_tick
