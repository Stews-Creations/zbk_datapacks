execute if data storage zbk_der_eisendrache:fire_quest placed run function zbk_der_eisendrache:quest/bows/fire/clock/management/retire_placements
execute if data storage zbk_der_eisendrache:fire_quest placed run return 0
# Retire old Fire test fixtures when their chunks load; Fire is now a fixed quest.
kill @e[type=marker,tag=de_bow_test,nbt={data:{quest:2}}]
execute if score #clock de_fq_stage matches 0 run function zbk_der_eisendrache:quest/bows/fire/clock/wall/restore
execute if score #clock de_fq_stage matches 0 run kill @e[tag=de_fq_runtime]
execute if score #clock de_fq_stage matches 0 run kill @e[tag=de_bow_2_runtime]
execute if score #clock de_fq_stage matches 0 run function zbk_der_eisendrache:quest/bows/fire/clock/display/sealed
execute unless score #clock de_fq_stage matches 1.. run return 0
kill @e[tag=de_fq_symbol]
execute unless loaded 158 168 -111 run return 0
execute unless entity @e[type=block_display,tag=de_fq_masonry] run function zbk_der_eisendrache:quest/bows/fire/clock/display/broken_masonry
function zbk_der_eisendrache:quest/bows/fire/clock/display/pickup_marker
execute positioned 157.0 167.6 -110.5 run function zbk_der_eisendrache:quest/bows/fire/clock/effects/available
execute unless entity @e[type=item_display,tag=de_fq_clock] positioned 158.98 168.5 -110.5 rotated 90 0 run function zbk_der_eisendrache:quest/bows/fire/clock/display/spawn
function zbk_der_eisendrache:quest/bows/fire/clock/display/ensure_wheel
execute unless score #clock de_fq_stage matches 1 run kill @e[tag=de_fq_falling_arrow]
execute unless score #clock de_fq_stage matches 1 run return 0
execute if score #clock de_fq_timer matches 13 run tp @e[type=item_display,tag=de_fq_falling_arrow] 157.0 167.6 -110.5 90 0
execute if score #clock de_fq_timer matches 12 run function zbk_der_eisendrache:quest/bows/fire/clock/animations/debris_fly
execute if score #clock de_fq_timer matches 7 positioned 157.85 167.4 -110.5 run playsound minecraft:block.gravel.break master @a[distance=..16] ~ ~ ~ 0.8 0.75 0.25
scoreboard players remove #clock de_fq_timer 1
execute if score #clock de_fq_timer matches ..0 run function zbk_der_eisendrache:quest/bows/fire/clock/animations/land
