scoreboard players set #rock de_fr_stage 3
data remove storage zbk_der_eisendrache:fire_quest flight
execute if loaded 159 180 -58 unless entity @e[tag=de_fr_orb] run function zbk_der_eisendrache:quest/bows/fire/rocket_rock/display/orb
playsound minecraft:entity.blaze.shoot master @a[x=159.5,y=180.5,z=-57.5,distance=..100] 159.5 180.5 -57.5 5 0.6
particle minecraft:flame 159.5 180.5 -57.5 1.2 1.2 1.2 0.08 120 force
