# Compensate the fixed item-display facing so the modeled front faces the room.
summon item_display ~ ~ ~ {Tags:["de_fq_runtime","de_fq_clock"],item_display:"fixed",item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"zbk_der_eisendrache:quest/bows/fire/clock"}},brightness:{block:12,sky:12},transformation:{scale:[2.5f,2.5f,2.5f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,1f,0f,0f]}}
tp @e[type=item_display,tag=de_fq_clock,limit=1] ~ ~ ~ ~ 0
