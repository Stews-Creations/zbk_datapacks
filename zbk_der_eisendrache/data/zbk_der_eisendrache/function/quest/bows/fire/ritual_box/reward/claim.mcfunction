execute unless score #active zbk.de matches 1 run return 0
execute unless score #orb_state de_ft_state matches 5 run return 0
execute unless score #phase de_fb_state matches 4 run return 0
execute unless score @s id = #2 de_bow_owner run return 0
execute unless score @s id = #buyer de_fb_owner run return 0
execute unless score @s de_fb_slot matches 1..3 run return 0
function zbk_der_eisendrache:quest/bows/fire/ritual_box/reward/find_slot
execute if score #target de_fb_slot matches 0 run return run tellraw @s {"text":"Free a weapon slot before collecting your fire bow.","color":"yellow"}
function zbk_der_eisendrache:combat/weapons/guns/bow/management/cancel_charge
execute if score #target de_fb_slot matches 1 run function zbk_der_eisendrache:combat/weapons/guns/bow/give/slot_1 with storage zbk:weapons guns.fire_bow
execute if score #target de_fb_slot matches 2 run function zbk_der_eisendrache:combat/weapons/guns/bow/give/slot_2 with storage zbk:weapons guns.fire_bow
execute if score #target de_fb_slot matches 3 run function zbk_der_eisendrache:combat/weapons/guns/bow/give/slot_3 with storage zbk:weapons guns.fire_bow
scoreboard players operation @s active_weapon = #target de_fb_slot
scoreboard players remove @s active_weapon 1
scoreboard players reset @s de_fb_slot
scoreboard players reset @s de_fb_tier
scoreboard players reset @s de_fb_elem
scoreboard players reset @s de_fb_ammo
scoreboard players set #phase de_fb_state 5
scoreboard players set #buyer de_fb_owner 0
function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/refresh
execute at @s run function zbk:player/inventory/weapons
