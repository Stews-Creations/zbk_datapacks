function zbk_der_eisendrache:quest/bows/fire/trail/shots/commit
scoreboard players add #epoch de_ft_state 1
kill @e[tag=de_ft_runtime]
execute align xyz if block ~ ~ ~ #minecraft:slabs[type=bottom] positioned ~0.5 ~0.52 ~0.5 run return run function zbk_der_eisendrache:quest/bows/fire/trail/anchor/create
execute align xyz positioned ~0.5 ~1.02 ~0.5 run return run function zbk_der_eisendrache:quest/bows/fire/trail/anchor/create
