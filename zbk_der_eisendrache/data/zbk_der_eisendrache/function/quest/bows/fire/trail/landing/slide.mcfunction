execute summon marker run function zbk_der_eisendrache:quest/bows/fire/trail/landing/sample
scoreboard players set #de_ft_drop temp 0
execute store result score #de_ft_landed temp run function zbk_der_eisendrache:quest/bows/fire/trail/landing/descend with storage zbk_der_eisendrache:fire_trail query
execute unless score #de_ft_landed temp matches 1 run return 0
function zbk_der_eisendrache:quest/bows/fire/trail/visuals/start_slide with storage zbk_der_eisendrache:fire_trail slide_origin
return 1
