scoreboard players add #fx de_fb_time 1
execute if score #fx de_fb_time matches 4.. run scoreboard players set #fx de_fb_time 0
execute if score #phase de_fb_state matches 1 if score #fx de_fb_time matches 0 run particle minecraft:small_flame ~ ~0.7 ~ 0.3 0.4 0.3 0.01 2 force @a[distance=..48]
execute if score #phase de_fb_state matches 2 if score #fx de_fb_time matches 0 run function zbk_der_eisendrache:quest/bows/fire/ritual_box/effects/charged
execute unless score #phase de_fb_state matches 3 run return 0
scoreboard players add #clock de_fb_time 1
execute if score #fx de_fb_time matches 0 run function zbk_der_eisendrache:quest/bows/fire/ritual_box/effects/beam
execute if score #clock de_fb_time matches 100.. run function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/ready
