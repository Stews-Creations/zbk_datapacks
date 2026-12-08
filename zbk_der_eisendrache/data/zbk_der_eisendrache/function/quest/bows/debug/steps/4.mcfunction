tp @s 147.5 161 -116.5 facing 146.5 162.4 -116.5
function zbk_der_eisendrache:quest/bows/electric/soul_pots/management/reset
scoreboard players set #electric de_el_progress 2
execute at @s run function zbk_der_eisendrache:quest/bows/electric/wall_panels/management/test_complete
