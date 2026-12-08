# Internal full quest reset; retain placement and refund pending bows safely.
function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/clear_runtime
scoreboard players set #phase de_fb_state 0
scoreboard players set #souls de_fb_souls 0
scoreboard players set #clock de_fb_time 0
scoreboard players set #buyer de_fb_owner 0
execute as @a[scores={de_fb_slot=1..3}] at @s run function zbk_der_eisendrache:quest/bows/fire/ritual_box/reward/recover
