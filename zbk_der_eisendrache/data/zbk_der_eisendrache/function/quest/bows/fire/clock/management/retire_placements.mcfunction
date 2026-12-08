# Never discard an old wall snapshot until every authored block has been restored.
execute unless data storage zbk_der_eisendrache:fire_quest placed run return 1
execute unless entity @e[type=marker,tag=de_fq_clock_marker] run return 0
execute unless entity @e[type=marker,tag=de_fq_arrow_marker] run return 0
execute store result score #de_fq_count temp if entity @e[type=marker,tag=de_fq_wall_marker]
execute unless score #de_fq_count temp = @e[type=marker,tag=de_fq_clock_marker,limit=1] de_fq_walls run return 0
execute as @e[type=marker,tag=de_fq_wall_marker,scores={de_fq_broken=1}] at @s run function zbk_der_eisendrache:quest/bows/fire/clock/management/restore_legacy_block with entity @s data
execute if entity @e[type=marker,tag=de_fq_wall_marker,scores={de_fq_broken=1}] run return 0
kill @e[tag=de_fq_runtime]
kill @e[tag=de_bow_2_runtime]
kill @e[type=marker,tag=de_fq_clock_marker]
kill @e[type=marker,tag=de_fq_wall_marker]
kill @e[type=marker,tag=de_fq_arrow_marker]
data remove storage zbk_der_eisendrache:fire_quest placed
return 1
