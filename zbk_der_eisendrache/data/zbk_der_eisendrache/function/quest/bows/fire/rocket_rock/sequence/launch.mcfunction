scoreboard players set #rock de_fr_stage 2
scoreboard players set #rock de_fr_timer 0
function zbk_der_eisendrache:quest/bows/fire/rocket_rock/display/sync
playsound minecraft:item.firecharge.use master @a[x=81.552,y=84.371,z=80.74,distance=..60] 81.552 84.371 80.74 3 0.7
particle minecraft:lava 81.552 84.371 80.74 0.35 0.35 0.2 0.1 24 force
function zbk_der_eisendrache:quest/bows/fire/rocket_rock/animations/path
