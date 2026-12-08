execute store result score #px de_fm run data get entity @s Pos[0] 1
execute store result score #pz de_fm run data get entity @s Pos[2] 1
scoreboard players operation #px de_fm /= #sixteen de_fm
scoreboard players operation #pz de_fm /= #sixteen de_fm
scoreboard players operation #bx de_fm = #px de_fm
scoreboard players remove #bx de_fm 1
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bx int 1 run scoreboard players get #bx de_fm
scoreboard players operation #bz de_fm = #pz de_fm
scoreboard players remove #bz de_fm 1
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bz int 1 run scoreboard players get #bz de_fm
function zbk_der_eisendrache:map_mask/view/bucket with storage zbk_der_eisendrache:map_mask view_bucket
scoreboard players operation #bx de_fm = #px de_fm
scoreboard players remove #bx de_fm 1
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bx int 1 run scoreboard players get #bx de_fm
scoreboard players operation #bz de_fm = #pz de_fm
scoreboard players add #bz de_fm 0
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bz int 1 run scoreboard players get #bz de_fm
function zbk_der_eisendrache:map_mask/view/bucket with storage zbk_der_eisendrache:map_mask view_bucket
scoreboard players operation #bx de_fm = #px de_fm
scoreboard players remove #bx de_fm 1
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bx int 1 run scoreboard players get #bx de_fm
scoreboard players operation #bz de_fm = #pz de_fm
scoreboard players add #bz de_fm 1
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bz int 1 run scoreboard players get #bz de_fm
function zbk_der_eisendrache:map_mask/view/bucket with storage zbk_der_eisendrache:map_mask view_bucket
scoreboard players operation #bx de_fm = #px de_fm
scoreboard players add #bx de_fm 0
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bx int 1 run scoreboard players get #bx de_fm
scoreboard players operation #bz de_fm = #pz de_fm
scoreboard players remove #bz de_fm 1
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bz int 1 run scoreboard players get #bz de_fm
function zbk_der_eisendrache:map_mask/view/bucket with storage zbk_der_eisendrache:map_mask view_bucket
scoreboard players operation #bx de_fm = #px de_fm
scoreboard players add #bx de_fm 0
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bx int 1 run scoreboard players get #bx de_fm
scoreboard players operation #bz de_fm = #pz de_fm
scoreboard players add #bz de_fm 0
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bz int 1 run scoreboard players get #bz de_fm
function zbk_der_eisendrache:map_mask/view/bucket with storage zbk_der_eisendrache:map_mask view_bucket
scoreboard players operation #bx de_fm = #px de_fm
scoreboard players add #bx de_fm 0
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bx int 1 run scoreboard players get #bx de_fm
scoreboard players operation #bz de_fm = #pz de_fm
scoreboard players add #bz de_fm 1
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bz int 1 run scoreboard players get #bz de_fm
function zbk_der_eisendrache:map_mask/view/bucket with storage zbk_der_eisendrache:map_mask view_bucket
scoreboard players operation #bx de_fm = #px de_fm
scoreboard players add #bx de_fm 1
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bx int 1 run scoreboard players get #bx de_fm
scoreboard players operation #bz de_fm = #pz de_fm
scoreboard players remove #bz de_fm 1
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bz int 1 run scoreboard players get #bz de_fm
function zbk_der_eisendrache:map_mask/view/bucket with storage zbk_der_eisendrache:map_mask view_bucket
scoreboard players operation #bx de_fm = #px de_fm
scoreboard players add #bx de_fm 1
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bx int 1 run scoreboard players get #bx de_fm
scoreboard players operation #bz de_fm = #pz de_fm
scoreboard players add #bz de_fm 0
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bz int 1 run scoreboard players get #bz de_fm
function zbk_der_eisendrache:map_mask/view/bucket with storage zbk_der_eisendrache:map_mask view_bucket
scoreboard players operation #bx de_fm = #px de_fm
scoreboard players add #bx de_fm 1
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bx int 1 run scoreboard players get #bx de_fm
scoreboard players operation #bz de_fm = #pz de_fm
scoreboard players add #bz de_fm 1
execute store result storage zbk_der_eisendrache:map_mask view_bucket.bz int 1 run scoreboard players get #bz de_fm
function zbk_der_eisendrache:map_mask/view/bucket with storage zbk_der_eisendrache:map_mask view_bucket
