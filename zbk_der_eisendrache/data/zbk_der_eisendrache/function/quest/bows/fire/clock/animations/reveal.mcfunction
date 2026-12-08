kill @e[tag=de_fq_symbol]
scoreboard players set #clock de_fq_stage 1
scoreboard players set #clock de_fq_timer 13
function zbk_der_eisendrache:quest/bows/fire/clock/wall/break
function zbk_der_eisendrache:quest/bows/fire/clock/display/pickup_marker
function zbk_der_eisendrache:quest/bows/fire/clock/display/spawn
execute positioned 157.85 168.5 -110.5 run playsound minecraft:block.stone.break master @a[distance=..24] ~ ~ ~ 1.4 0.9 0.4
function zbk_der_eisendrache:quest/bows/fire/clock/animations/debris_spawn
particle minecraft:cloud ~ ~ ~ 0.6 0.6 0.2 0.04 25 force
summon item_display ~ ~ ~ {Tags:["de_fq_runtime","de_fq_falling_arrow"],teleport_duration:12,item_display:"fixed",item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"zbk_der_eisendrache:quest/bows/arrows/fire_broken"}},brightness:{block:15,sky:15},transformation:{scale:[0.65f,0.65f,0.65f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

execute positioned 157.0 167.6 -110.5 run function zbk_der_eisendrache:quest/bows/fire/clock/effects/reveal
