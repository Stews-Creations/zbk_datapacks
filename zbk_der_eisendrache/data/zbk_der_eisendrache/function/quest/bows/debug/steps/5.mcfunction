tp @s 159.5 164 -69.5 facing 158.5 164.7 -69.5
function zbk_der_eisendrache:quest/bows/electric/soul_pots/management/reset
scoreboard players set #electric de_el_progress 3
execute at @s run function zbk_der_eisendrache:quest/bows/electric/soul_pots/management/test_complete
