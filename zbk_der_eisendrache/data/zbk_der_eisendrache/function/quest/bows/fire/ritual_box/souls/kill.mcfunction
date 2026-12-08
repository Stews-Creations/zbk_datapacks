execute unless entity @s[type=zombified_piglin,tag=!combat_ignore,tag=!turned_zombie] run return 0
execute if entity @s[tag=de_fb_kill_reported] run return 0
tag @s add de_fb_kill_reported
function zbk_der_eisendrache:quest/bows/fire/ritual_box/souls/accept
