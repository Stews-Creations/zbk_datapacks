# Called by the shared inventory event, including after reconnect or map cleanup.
execute unless score @s de_fb_slot matches 1..3 run return 0
execute if score #phase de_fb_state matches 3..4 if score @s id = #buyer de_fb_owner run return 0
function zbk_der_eisendrache:quest/bows/fire/ritual_box/reward/find_slot
execute if score #target de_fb_slot matches 0 run return 0
execute if score #target de_fb_slot matches 1 run function zbk_der_eisendrache:quest/bows/fire/ritual_box/reward/refund {slot:1}
execute if score #target de_fb_slot matches 2 run function zbk_der_eisendrache:quest/bows/fire/ritual_box/reward/refund {slot:2}
execute if score #target de_fb_slot matches 3 run function zbk_der_eisendrache:quest/bows/fire/ritual_box/reward/refund {slot:3}
scoreboard players reset @s de_fb_slot
scoreboard players reset @s de_fb_tier
scoreboard players reset @s de_fb_elem
scoreboard players reset @s de_fb_ammo
execute at @s run function zbk:player/inventory/weapons
