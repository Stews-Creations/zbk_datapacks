# Sphere against the backing-wall box, using the current weapon blast radius.
# Coordinates use hundredths of a block. Reject distant axes before squaring.
scoreboard players set #negative_one temp -1
summon marker ~ ~ ~ {Tags:["de_ft_blast_sample"]}
execute store result score #ft_blast_x temp run data get entity @e[type=marker,tag=de_ft_blast_sample,limit=1] Pos[0] 100
execute store result score #ft_blast_y temp run data get entity @e[type=marker,tag=de_ft_blast_sample,limit=1] Pos[1] 100
execute store result score #ft_blast_z temp run data get entity @e[type=marker,tag=de_ft_blast_sample,limit=1] Pos[2] 100
kill @e[type=marker,tag=de_ft_blast_sample]
scoreboard players set #ft_blast_scale temp 100
scoreboard players operation #ft_blast_radius temp = #explosive_radius stats
scoreboard players operation #ft_blast_radius temp *= #ft_blast_scale temp
scoreboard players set #ft_blast_sum temp 0
$scoreboard players set #ft_blast_min temp $(xmin)
$scoreboard players set #ft_blast_max temp $(xmax)
scoreboard players operation #ft_blast_near temp = #ft_blast_x temp
scoreboard players operation #ft_blast_near temp > #ft_blast_min temp
scoreboard players operation #ft_blast_near temp < #ft_blast_max temp
scoreboard players operation #ft_blast_x temp -= #ft_blast_near temp
execute if score #ft_blast_x temp matches ..-1 run scoreboard players operation #ft_blast_x temp *= #negative_one temp
execute if score #ft_blast_x temp > #ft_blast_radius temp run return 0
scoreboard players operation #ft_blast_x temp *= #ft_blast_x temp
scoreboard players operation #ft_blast_sum temp += #ft_blast_x temp
$scoreboard players set #ft_blast_min temp $(ymin)
$scoreboard players set #ft_blast_max temp $(ymax)
scoreboard players operation #ft_blast_near temp = #ft_blast_y temp
scoreboard players operation #ft_blast_near temp > #ft_blast_min temp
scoreboard players operation #ft_blast_near temp < #ft_blast_max temp
scoreboard players operation #ft_blast_y temp -= #ft_blast_near temp
execute if score #ft_blast_y temp matches ..-1 run scoreboard players operation #ft_blast_y temp *= #negative_one temp
execute if score #ft_blast_y temp > #ft_blast_radius temp run return 0
scoreboard players operation #ft_blast_y temp *= #ft_blast_y temp
scoreboard players operation #ft_blast_sum temp += #ft_blast_y temp
$scoreboard players set #ft_blast_min temp $(zmin)
$scoreboard players set #ft_blast_max temp $(zmax)
scoreboard players operation #ft_blast_near temp = #ft_blast_z temp
scoreboard players operation #ft_blast_near temp > #ft_blast_min temp
scoreboard players operation #ft_blast_near temp < #ft_blast_max temp
scoreboard players operation #ft_blast_z temp -= #ft_blast_near temp
execute if score #ft_blast_z temp matches ..-1 run scoreboard players operation #ft_blast_z temp *= #negative_one temp
execute if score #ft_blast_z temp > #ft_blast_radius temp run return 0
scoreboard players operation #ft_blast_z temp *= #ft_blast_z temp
scoreboard players operation #ft_blast_sum temp += #ft_blast_z temp
scoreboard players operation #ft_blast_radius temp *= #ft_blast_radius temp
execute if score #ft_blast_sum temp <= #ft_blast_radius temp run return run function zbk_der_eisendrache:quest/bows/fire/trail/management/success
return 0
