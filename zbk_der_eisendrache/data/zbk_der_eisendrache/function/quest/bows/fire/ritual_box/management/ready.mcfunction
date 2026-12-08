scoreboard players set #phase de_fb_state 4
function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/refresh
particle minecraft:flash{color:[1.0,0.35,0.02,1.0]} ~ ~1.4 ~ 0 0 0 0 1 force @a[distance=..48]
execute as @a if score @s id = #buyer de_fb_owner at @s run playsound zbk_der_eisendrache:der_eisendrache.quest.bows.electric.bow_pickup master @s ~ ~ ~ 1 1
