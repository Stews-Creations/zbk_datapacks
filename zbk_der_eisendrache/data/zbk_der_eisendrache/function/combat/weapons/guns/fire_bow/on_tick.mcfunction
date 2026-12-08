# Run outside the active-map guard too, for orphan recovery after map changes.
execute as @e[type=marker,tag=de_fire_center] at @s run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/tick
execute as @e[tag=de_fire_held] at @s run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/hold
execute as @e[type=item_display,tag=de_fire_shard] at @s run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/visuals/tick
