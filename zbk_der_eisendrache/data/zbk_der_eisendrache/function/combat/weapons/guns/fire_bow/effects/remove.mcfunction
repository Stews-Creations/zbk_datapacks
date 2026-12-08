scoreboard players operation #fire_link stats = @s de_fire_id
execute as @e[tag=de_fire_held] if score @s de_fire_id = #fire_link stats at @s run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/release
execute as @e[type=item_display,tag=de_fire_shard] if score @s de_fire_id = #fire_link stats run kill @s
kill @s
