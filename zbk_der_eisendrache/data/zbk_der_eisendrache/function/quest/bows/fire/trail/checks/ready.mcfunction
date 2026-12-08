execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #total de_fs_stage matches 3 run return 0
execute unless score #revealed de_fp_state matches 1 run return 0
execute unless score #symbol de_fp_state matches 1..3 run return 0
return 1
