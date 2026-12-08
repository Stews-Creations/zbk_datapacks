# Context: persistent ritual marker at its position and rotation.
# Rebuild only the presentation required by the current phase; the active latch supports transition cleanup.

execute unless score #active zbk.de matches 1 run return 0
execute unless score #orb_state de_ft_state matches 5 run return 0
scoreboard players set #active de_fb_state 1
execute if score #phase de_fb_state matches 1..2 unless entity @e[type=item_display,tag=de_fb_arrow] run function zbk_der_eisendrache:quest/bows/fire/ritual_box/spawning/arrow
execute if score #phase de_fb_state matches 4 unless entity @e[type=item_display,tag=de_fb_bow] run function zbk_der_eisendrache:quest/bows/fire/ritual_box/spawning/bow
execute if score #phase de_fb_state matches 0 unless entity @e[type=interaction,tag=de_fb_interaction] run function zbk_der_eisendrache:quest/bows/fire/ritual_box/spawning/interaction {label:"place arrow"}
execute if score #phase de_fb_state matches 2 unless entity @e[type=interaction,tag=de_fb_interaction] run function zbk_der_eisendrache:quest/bows/fire/ritual_box/spawning/interaction {label:"offer bow"}
execute if score #phase de_fb_state matches 4 unless entity @e[type=interaction,tag=de_fb_interaction] run function zbk_der_eisendrache:quest/bows/fire/ritual_box/spawning/interaction {label:"pick up fire bow"}
