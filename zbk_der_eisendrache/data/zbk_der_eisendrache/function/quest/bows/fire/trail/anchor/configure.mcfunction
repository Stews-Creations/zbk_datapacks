tag @s add de_ft_runtime
tag @s add de_ft_anchor
scoreboard players operation @s de_ft_epoch = #epoch de_ft_state
data modify storage zbk_der_eisendrache:fire_trail anchor.x set from entity @s Pos[0]
data modify storage zbk_der_eisendrache:fire_trail anchor.y set from entity @s Pos[1]
data modify storage zbk_der_eisendrache:fire_trail anchor.z set from entity @s Pos[2]
function zbk_der_eisendrache:quest/bows/fire/trail/visuals/spawn
