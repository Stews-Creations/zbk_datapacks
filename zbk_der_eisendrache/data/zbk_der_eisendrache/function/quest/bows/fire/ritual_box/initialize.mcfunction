function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/clear_runtime
execute unless score #active zbk.de matches 1 run return 0
function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/ensure_marker
execute as @e[type=marker,tag=de_fb_marker] at @s rotated as @s run function zbk_der_eisendrache:quest/bows/fire/ritual_box/display/sync
