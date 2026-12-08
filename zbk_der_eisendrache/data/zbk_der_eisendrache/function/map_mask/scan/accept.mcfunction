$data modify storage zbk_der_eisendrache:map_mask cells."$(x),$(y),$(z)" set value 1b
$data modify storage zbk_der_eisendrache:map_mask queue append value {x:$(x),y:$(y),z:$(z),d:$(d)}
scoreboard players add #count de_fm 1
$scoreboard players set #bx de_fm $(x)
$scoreboard players set #bz de_fm $(z)
scoreboard players operation #bx de_fm /= #sixteen de_fm
scoreboard players operation #bz de_fm /= #sixteen de_fm
execute store result storage zbk_der_eisendrache:map_mask bucket.bx int 1 run scoreboard players get #bx de_fm
execute store result storage zbk_der_eisendrache:map_mask bucket.bz int 1 run scoreboard players get #bz de_fm
$data modify storage zbk_der_eisendrache:map_mask bucket.cell set value {x:$(x),y:$(y),z:$(z)}
function zbk_der_eisendrache:map_mask/scan/bucket with storage zbk_der_eisendrache:map_mask bucket
