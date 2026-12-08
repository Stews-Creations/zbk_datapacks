scoreboard players set #orb_state de_ft_state 4
function zbk_der_eisendrache:quest/bows/fire/trail/fireplace/clear
scoreboard players set #arrow_y de_ft_state 17000
kill @e[type=item_display,tag=de_fr_orb]
execute positioned 159.5 170 -57.5 run particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a
execute positioned 159.5 170 -57.5 run particle minecraft:flame ~ ~ ~ 1.5 1.5 1.5 0.15 100 force @a
execute as @a at @s run playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 0.8
function zbk_der_eisendrache:quest/bows/fire/trail/orb/arrow_tick
